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

        $script = preg_replace('/^--.*$/m', '', file_get_contents(base_path('db/opdracht4-testdata.sql')));

        foreach (array_filter(array_map('trim', explode(';', $script))) as $statement) {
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

        $productId = DB::table('Product')->where('Barcode', '8719587323277')->value('Id');

        DB::table('ProductPerAllergeen')->where('ProductId', $productId)->delete();
        DB::table('ProductPerLeverancier')->where('ProductId', $productId)->delete();
        DB::table('Leverancier')->where('LeverancierNummer', 'L1029234599')->delete();
        DB::table('Product')->where('Id', $productId)->delete();

        DB::statement("UPDATE ProductPerLeverancier
            SET DatumLevering = DATE_ADD(DatumLevering, INTERVAL 18 MONTH),
                DatumEerstVolgendeLevering = DATE_ADD(DatumEerstVolgendeLevering, INTERVAL 18 MONTH)
            WHERE Id <= 17 AND DatumLevering BETWEEN '2023-04-09' AND '2023-04-21'");
    }
};
