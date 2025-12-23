<?php

use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

// ... semua route Anda TANPA DIUBAH ...

// ==================== A. LOGIN = GET USER ====================
// GANTI DARI Route::post MENJADI Route::get
Route::get('/login', function(\Illuminate\Http\Request $request) {
    try {
        // Ambil username dan password dari query parameters (GET)
        $username = $request->query('username');  // Ganti dari input() ke query()
        $password = $request->query('password');  // Ganti dari input() ke query()

        // Validasi
        if (empty($username) || empty($password)) {
            return response()->json([
                'success' => false,
                'message' => 'Username dan password harus diisi'
            ], 400);
        }

        $user = DB::table('users')->where('username', $username)->first();

        if (!$user || !Hash::check($password, $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Username atau password salah'
            ], 401);
        }

        // Update token
        $token = bin2hex(random_bytes(32));
        DB::table('users')->where('id_user', $user->id_user)->update([
            'remember_token' => $token,
            'updated_at' => now()
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Login berhasil',
            'token' => $token,
            'user' => [
                'id_user' => $user->id_user,
                'username' => $user->username,
                'nama_pengguna' => $user->nama_pengguna,
                'email' => $user->email,
                'role' => $user->role,
                'foto_profil' => $user->foto_profil
            ]
        ]);

    } catch (\Exception $e) {
        return response()->json([
            'success' => false,
            'message' => 'Terjadi kesalahan: ' . $e->getMessage()
        ], 500);
    }
});


// ==================== B. REGISTER = POST USER (+EMAIL) ====================
Route::post('/register', function(\Illuminate\Http\Request $request) {
    try {
        // Ambil data
        $data = $request->only(['username', 'password', 'nama_pengguna', 'email']);

        // Validasi
        if (empty($data['username']) || empty($data['password']) || empty($data['nama_pengguna'])) {
            return response()->json([
                'success' => false,
                'message' => 'Username, password, dan nama wajib diisi'
            ], 400);
        }

        // Cek username sudah ada
        if (DB::table('users')->where('username', $data['username'])->exists()) {
            return response()->json([
                'success' => false,
                'message' => 'Username sudah digunakan'
            ], 400);
        }

        // Cek email jika diisi
        if (!empty($data['email']) && DB::table('users')->where('email', $data['email'])->exists()) {
            return response()->json([
                'success' => false,
                'message' => 'Email sudah digunakan'
            ], 400);
        }

        // Insert
        $id = DB::table('users')->insertGetId([
            'username' => $data['username'],
            'password' => Hash::make($data['password']),
            'nama_pengguna' => $data['nama_pengguna'],
            'email' => $data['email'] ?? null,
            'role' => 'siswa', // Default role
            'created_at' => now(),
            'updated_at' => now()
        ]);

        // Auto login setelah register
        $token = bin2hex(random_bytes(32));
        DB::table('users')->where('id_user', $id)->update([
            'remember_token' => $token
        ]);

        $user = DB::table('users')->where('id_user', $id)->first();

        return response()->json([
            'success' => true,
            'message' => 'Registrasi berhasil',
            'token' => $token,
            'user' => [
                'id_user' => $user->id_user,
                'username' => $user->username,
                'nama_pengguna' => $user->nama_pengguna,
                'email' => $user->email,
                'role' => $user->role
            ]
        ], 201);

    } catch (\Exception $e) {
        return response()->json([
            'success' => false,
            'message' => 'Terjadi kesalahan: ' . $e->getMessage()
        ], 500);
    }
});

// ==================== C. PROFILE = GET USER ====================
Route::get('/profile', function(\Illuminate\Http\Request $request) {
    try {
        $token = $request->header('Authorization');

        if (!$token) {
            return response()->json([
                'success' => false,
                'message' => 'Token tidak ditemukan'
            ], 401);
        }

        $user = DB::table('users')->where('remember_token', $token)->first();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'Token tidak valid'
            ], 401);
        }

        return response()->json([
            'success' => true,
            'user' => [
                'id_user' => $user->id_user,
                'username' => $user->username,
                'nama_pengguna' => $user->nama_pengguna,
                'email' => $user->email,
                'role' => $user->role,
                'foto_profil' => $user->foto_profil
            ]
        ]);

    } catch (\Exception $e) {
        return response()->json([
            'success' => false,
            'message' => 'Terjadi kesalahan'
        ], 500);
    }
});

// ==================== D. EDIT PROFILE = PUT USER ====================
Route::put('/profile', function(\Illuminate\Http\Request $request) {
    try {
        $token = $request->header('Authorization');

        if (!$token) {
            return response()->json([
                'success' => false,
                'message' => 'Token tidak ditemukan'
            ], 401);
        }

        $user = DB::table('users')->where('remember_token', $token)->first();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'Token tidak valid'
            ], 401);
        }

        // Data yang boleh diupdate
        $updates = [];

        if ($request->has('nama_pengguna')) {
            $updates['nama_pengguna'] = $request->input('nama_pengguna');
        }

        if ($request->has('email')) {
            $email = $request->input('email');
            // Cek email unique (kecuali email sendiri)
            if ($email && $email !== $user->email) {
                if (DB::table('users')->where('email', $email)->where('id_user', '!=', $user->id_user)->exists()) {
                    return response()->json([
                        'success' => false,
                        'message' => 'Email sudah digunakan'
                    ], 400);
                }
            }
            $updates['email'] = $email;
        }

        // Update foto profil jika ada
        if ($request->hasFile('foto_profil')) {
            $file = $request->file('foto_profil');
            $fileName = time() . '_' . $file->getClientOriginalName();
            $file->storeAs('public/profiles', $fileName);
            $updates['foto_profil'] = 'storage/profiles/' . $fileName;
        }

        $updates['updated_at'] = now();

        // Update database
        DB::table('users')->where('id_user', $user->id_user)->update($updates);

        // Get updated user
        $updatedUser = DB::table('users')->where('id_user', $user->id_user)->first();

        return response()->json([
            'success' => true,
            'message' => 'Profile berhasil diupdate',
            'user' => [
                'id_user' => $updatedUser->id_user,
                'username' => $updatedUser->username,
                'nama_pengguna' => $updatedUser->nama_pengguna,
                'email' => $updatedUser->email,
                'role' => $updatedUser->role,
                'foto_profil' => $updatedUser->foto_profil
            ]
        ]);

    } catch (\Exception $e) {
        return response()->json([
            'success' => false,
            'message' => 'Terjadi kesalahan: ' . $e->getMessage()
        ], 500);
    }
});

// ==================== E. PENGADUAN = POST ITEMS ====================
Route::post('/pengaduan', function(\Illuminate\Http\Request $request) {
    try {
        $token = $request->header('Authorization');

        if (!$token) {
            return response()->json([
                'success' => false,
                'message' => 'Token tidak ditemukan'
            ], 401);
        }

        $user = DB::table('users')->where('remember_token', $token)->first();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'Token tidak valid'
            ], 401);
        }

        // Validasi
        if (empty($request->input('nama_pengaduan')) || empty($request->input('lokasi'))) {
            return response()->json([
                'success' => false,
                'message' => 'Nama pengaduan dan lokasi wajib diisi'
            ], 400);
        }

        // Handle foto
        $fotoPath = null;
        if ($request->hasFile('foto')) {
            $file = $request->file('foto');
            $fileName = 'pengaduan_' . time() . '_' . $file->getClientOriginalName();
            $file->storeAs('public/pengaduan_images', $fileName);
            $fotoPath = 'storage/pengaduan_images/' . $fileName;
        }

        // Buat pengaduan
        $pengaduanId = DB::table('pengaduan')->insertGetId([
            'nama_pengaduan' => $request->input('nama_pengaduan'),
            'deskripsi' => $request->input('deskripsi', ''),
            'lokasi' => $request->input('lokasi'),
            'foto' => $fotoPath,
            'status' => 'Diajukan',
            'id_user' => $user->id_user,
            'id_item' => $request->input('id_item'),
            'tgl_pengajuan' => now(),
            'created_at' => now(),
            'updated_at' => now()
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Pengaduan berhasil diajukan',
            'data' => [
                'id_pengaduan' => $pengaduanId
            ]
        ], 201);

    } catch (\Exception $e) {
        return response()->json([
            'success' => false,
            'message' => 'Terjadi kesalahan: ' . $e->getMessage()
        ], 500);
    }
});

// ==================== F. HISTORY = GET PENGADUAN WHERE ID_USER ====================
Route::get('/pengaduan/history', function(\Illuminate\Http\Request $request) {
    try {
        $token = $request->header('Authorization');

        if (!$token) {
            return response()->json([
                'success' => false,
                'message' => 'Token tidak ditemukan'
            ], 401);
        }

        $user = DB::table('users')->where('remember_token', $token)->first();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'Token tidak valid'
            ], 401);
        }

        $pengaduan = DB::table('pengaduan')
            ->where('id_user', $user->id_user)
            ->orderBy('created_at', 'desc')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $pengaduan
        ]);

    } catch (\Exception $e) {
        return response()->json([
            'success' => false,
            'message' => 'Terjadi kesalahan: ' . $e->getMessage()
        ], 500);
    }
});

// ==================== EXTRA: GET DROPDOWN DATA ====================
Route::get('/dropdown', function() {
    try {
        $items = DB::table('items')->select('id_item as id', 'nama_item as nama')->get();
        $lokasi = DB::table('lokasi')->select('id_lokasi as id', 'nama_lokasi as nama')->get();

        return response()->json([
            'success' => true,
            'items' => $items,
            'lokasi' => $lokasi
        ]);

    } catch (\Exception $e) {
        return response()->json([
            'success' => false,
            'message' => 'Terjadi kesalahan: ' . $e->getMessage()
        ], 500);
    }
});

// ==================== TEST ENDPOINT ====================
Route::get('/test', function() {
    return response()->json([
        'success' => true,
        'message' => 'API Pengaduan Sarpras Ready!',
        'timestamp' => now()
    ]);
});
