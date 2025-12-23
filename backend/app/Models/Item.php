<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Item extends Model
{
    protected $table = 'items';
    protected $primaryKey = 'id_item';
    public $timestamps = true;

    protected $fillable = [
        'nama_item',
        'lokasi',
        'deskripsi',
        'foto'
    ];

    // Relasi ke pengaduan
    public function pengaduans()
    {
        return $this->hasMany(Pengaduan::class, 'id_item', 'id_item');
    }
}
