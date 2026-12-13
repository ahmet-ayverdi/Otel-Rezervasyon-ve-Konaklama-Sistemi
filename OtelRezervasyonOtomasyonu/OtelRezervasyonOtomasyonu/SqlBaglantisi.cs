using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace OtelRezervasyonOtomasyonu
{
    public class SqlBaglantisi
    {
        public SqlConnection Baglan()
        {
            SqlConnection baglanti = new SqlConnection(@"Server=localhost;Database=Otel_Rezervasyon_ve_Konaklama_Sistemi;Trusted_Connection=True;");
            baglanti.Open();
            return baglanti;
        }
    }
}
