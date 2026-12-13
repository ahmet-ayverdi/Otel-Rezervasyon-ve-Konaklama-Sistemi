using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace OtelRezervasyonOtomasyonu
{
    public partial class FrmAnaMenu : Form
    {
        SqlBaglantisi bgl = new SqlBaglantisi();
        private readonly int _kullaniciId;
        private readonly string _eposta;
        private readonly string _rol;
        public FrmAnaMenu(int kullaniciId, string eposta, string rol)
        {
            InitializeComponent();
            _kullaniciId = kullaniciId;
            _eposta = eposta;
            _rol = rol;
        }

        private void FrmAnaMenu_Load(object sender, EventArgs e)
        {
            lblKullaniciBilgi.Text = $"Aktif Kullanıcı: {_eposta} | Yetki: {_rol.ToUpper()}";
            YetkileriAyarla();
            OdaDurumlariniGetir();
        }
        
        private void YetkileriAyarla()
        {
            string roller =_rol.ToLower().Trim();
            if (roller == "yönetici")
            { 
            }
            else if(roller =="resepsiyonist")
            {
                btnPersoneller.Enabled = false;
            }
            else if(roller =="kat hizmetleri")
            {
                btnMusteriler.Enabled = false;
                btnRezervasyon.Enabled = false;
                btnOdemeler.Enabled = false;
                btnPersoneller.Enabled = false;
            }
            else if(roller=="musteri")
            {
                btnMusteriler.Enabled = false;
                btnOdemeler.Enabled = false;
                btnPersoneller.Enabled = false;
            }
        }
        public void OdaDurumlariniGetir()
        {
            try
            {
                using (SqlConnection baglanti=bgl.Baglan())
                {
                    string sorgu = @"SELECT 
                                        COUNT(CASE WHEN Durum = 'Bos' THEN 1 END) AS BosSayisi,
                                        COUNT(CASE WHEN Durum = 'Dolu' THEN 1 END) AS DoluSayisi,
                                        COUNT(CASE WHEN Durum = 'Temizlikte' THEN 1 END) AS TemizlikSayisi,
                                        COUNT(CASE WHEN Durum = 'Bakimda' THEN 1 END) AS BakimSayisi
                                     FROM odalar";
                    using (SqlCommand komut = new SqlCommand(sorgu, baglanti))
                    using (SqlDataReader dr = komut.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            lblBosOda.Text = "Boş Oda: " + dr["BosSayisi"].ToString();
                            lblDoluOda.Text = "Dolu Oda: " + dr["DoluSayisi"].ToString();
                            lblTemizlikOda.Text = "Temizlikte: " + dr["TemizlikSayisi"].ToString();
                            lblBakimOda.Text = "Bakımda: " + dr["BakimSayisi"].ToString();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Oda özetleri yüklenirken hata oluştu: " + ex.Message, "Hata", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        private void btnCikis_Click(object sender, EventArgs e)
        {
            FrmGiris giris = new FrmGiris();
            giris.Show();
            this.Close();
        }
    }
}
        
    

