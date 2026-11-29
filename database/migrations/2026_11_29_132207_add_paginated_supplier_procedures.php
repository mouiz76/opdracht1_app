<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        if (DB::getDriverName() !== 'mysql') {
            return;
        }

        $this->down();

        $script = file_get_contents(base_path('db/leveranciers-paginering.sql'));
        $script = preg_replace('/^DELIMITER .*$/m', '', $script);

        foreach (array_filter(array_map('trim', explode('$$', $script))) as $statement) {
            DB::unprepared($statement);
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        if (DB::getDriverName() !== 'mysql') {
            return;
        }

        DB::unprepared('DROP PROCEDURE IF EXISTS sp_GetGeleverdeProductenPagina');
        DB::unprepared('DROP PROCEDURE IF EXISTS sp_GetLeveranciersOverzichtPagina');
    }
};
