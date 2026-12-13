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

        $this->voerScriptUit('db/opdracht4-procedures.sql');
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        if (DB::getDriverName() !== 'mysql') {
            return;
        }

        foreach (['sp_GetAllergenen', 'sp_GetProductenMetAllergenenPagina', 'sp_GetLeverancierGegevensVanProduct', 'sp_GetGeleverdeProductenPagina'] as $procedure) {
            DB::unprepared("DROP PROCEDURE IF EXISTS {$procedure}");
        }

        $this->voerScriptUit('db/leveranciers-paginering.sql');
    }

    private function voerScriptUit(string $pad): void
    {
        $script = preg_replace('/^DELIMITER .*$/m', '', file_get_contents(base_path($pad)));

        foreach (array_filter(array_map('trim', explode('$$', $script))) as $statement) {
            DB::unprepared($statement);
        }
    }
};
