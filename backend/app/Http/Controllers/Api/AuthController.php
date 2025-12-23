<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    // REGISTER - SUPER SIMPLE
    public function register(Request $request)
    {
        try {
            // Ambil data dari request
            $username = $request->input('username');
            $password = $request->input('password');
            $nama = $request->input('nama_pengguna');
            $role = $request->input('role', 'siswa');

            // Validasi manual
            if (empty($username) || empty($password) || empty($nama)) {
                return response()->json([
                    'status' => 'error',
                    'message' => 'Username, password, dan nama wajib diisi'
                ], 400);
            }

            // Cek username sudah ada
            $exists = DB::table('users')->where('username', $username)->exists();
            if ($exists) {
                return response()->json([
                    'status' => 'error',
                    'message' => 'Username sudah digunakan'
                ], 400);
            }

            // Insert ke database
            $userId = DB::table('users')->insertGetId([
                'username' => $username,
                'password' => Hash::make($password),
                'nama_pengguna' => $nama,
                'role' => $role,
                'created_at' => now(),
                'updated_at' => now()
            ]);

            return response()->json([
                'status' => 'success',
                'message' => 'Registrasi berhasil',
                'data' => [
                    'id_user' => $userId,
                    'username' => $username,
                    'nama_pengguna' => $nama,
                    'role' => $role
                ]
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => 'Terjadi kesalahan: ' . $e->getMessage()
            ], 500);
        }
    }

    // LOGIN - SUPER SIMPLE
    public function login(Request $request)
    {
        try {
            $username = $request->input('username');
            $password = $request->input('password');

            // Cari user
            $user = DB::table('users')->where('username', $username)->first();

            if (!$user) {
                return response()->json([
                    'status' => 'error',
                    'message' => 'Username tidak ditemukan'
                ], 401);
            }

            // Verifikasi password
            if (!Hash::check($password, $user->password)) {
                return response()->json([
                    'status' => 'error',
                    'message' => 'Password salah'
                ], 401);
            }

            // Buat token sederhana (random string)
            $token = bin2hex(random_bytes(32));

            // Simpan token (sementara di database)
            DB::table('users')->where('id_user', $user->id_user)->update([
                'remember_token' => $token,
                'updated_at' => now()
            ]);

            return response()->json([
                'status' => 'success',
                'message' => 'Login berhasil',
                'data' => [
                    'id_user' => $user->id_user,
                    'username' => $user->username,
                    'nama_pengguna' => $user->nama_pengguna,
                    'role' => $user->role,
                    'token' => $token
                ]
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => 'Terjadi kesalahan: ' . $e->getMessage()
            ], 500);
        }
    }

    // PROFILE - SUPER SIMPLE
    public function profile(Request $request)
    {
        try {
            $token = $request->header('Authorization');

            if (!$token) {
                return response()->json([
                    'status' => 'error',
                    'message' => 'Token tidak ditemukan'
                ], 401);
            }

            // Cari user by token
            $user = DB::table('users')->where('remember_token', $token)->first();

            if (!$user) {
                return response()->json([
                    'status' => 'error',
                    'message' => 'Token tidak valid'
                ], 401);
            }

            return response()->json([
                'status' => 'success',
                'data' => [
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
                'status' => 'error',
                'message' => 'Terjadi kesalahan'
            ], 500);
        }
    }
}
