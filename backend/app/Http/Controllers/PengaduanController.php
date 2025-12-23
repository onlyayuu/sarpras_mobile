<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Pengaduan;
use App\Models\Item;
use App\Models\Lokasi;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class PengaduanController extends Controller
{
    // Get semua data untuk dropdown
    public function getDropdownData()
    {
        $items = Item::select('id_item', 'nama_item')->get();
        $lokasis = Lokasi::select('id_lokasi', 'nama_lokasi')->get();

        return response()->json([
            'success' => true,
            'items' => $items,
            'lokasis' => $lokasis
        ]);
    }

    // Buat pengaduan baru
    public function store(Request $request)
    {
        $user = $request->user();

        $request->validate([
            'nama_pengaduan' => 'required|string|max:200',
            'deskripsi' => 'required|string',
            'lokasi' => 'required|string|max:200',
            'id_item' => 'nullable|integer|exists:items,id_item',
            'foto' => 'nullable|image|max:2048',
            'item_baru' => 'nullable|string|max:200', // Jika item tidak ada di dropdown
            'lokasi_item_baru' => 'nullable|string|max:200' // Jika item baru
        ]);

        $fotoPath = null;
        if ($request->hasFile('foto')) {
            $fotoName = 'pengaduan_' . time() . '_' . $request->file('foto')->getClientOriginalName();
            $request->file('foto')->storeAs('public/pengaduan_images', $fotoName);
            $fotoPath = 'storage/pengaduan_images/' . $fotoName;
        }

        // Jika item tidak ada di dropdown, buat item baru
        $idItem = $request->id_item;
        if ($request->item_baru && !$request->id_item) {
            $item = Item::create([
                'nama_item' => $request->item_baru,
                'lokasi' => $request->lokasi_item_baru,
                'deskripsi' => 'Item dari pengaduan: ' . $request->nama_pengaduan,
                'created_at' => now(),
                'updated_at' => now()
            ]);
            $idItem = $item->id_item;
        }

        $pengaduan = Pengaduan::create([
            'nama_pengaduan' => $request->nama_pengaduan,
            'deskripsi' => $request->deskripsi,
            'lokasi' => $request->lokasi,
            'foto' => $fotoPath,
            'status' => 'Diajukan',
            'id_user' => $user->id_user,
            'id_item' => $idItem,
            'tgl_pengajuan' => now(),
            'created_at' => now(),
            'updated_at' => now()
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Pengaduan berhasil diajukan',
            'pengaduan' => $pengaduan
        ], 201);
    }

    // Get history pengaduan user
    public function history(Request $request)
    {
        $user = $request->user();

        $pengaduans = Pengaduan::where('id_user', $user->id_user)
            ->with('item')
            ->orderBy('created_at', 'desc')
            ->get();

        return response()->json([
            'success' => true,
            'pengaduans' => $pengaduans
        ]);
    }

    // Get detail pengaduan
    public function show($id)
    {
        $pengaduan = Pengaduan::with(['user', 'item'])
            ->find($id);

        if (!$pengaduan) {
            return response()->json([
                'success' => false,
                'message' => 'Pengaduan tidak ditemukan'
            ], 404);
        }

        return response()->json([
            'success' => true,
            'pengaduan' => $pengaduan
        ]);
    }
}
