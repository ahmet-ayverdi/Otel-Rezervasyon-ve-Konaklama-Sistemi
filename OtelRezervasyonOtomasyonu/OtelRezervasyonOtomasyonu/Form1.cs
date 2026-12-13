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
    public partial class FrmGiris : Form
    {
        SqlBaglantisi bgl = new SqlBaglantisi();
        public FrmGiris()
        {
            InitializeComponent();
        }

        private void btnGiris_Click(object sender, EventArgs e)
        {

            if (string.IsNullOrWhiteSpace(txtEposta.Text) || string.IsNullOrWhiteSpace(txtSifre.Text))
            {
                MessageBox.Show("Lütfen e-posta ve şifre alanlarını doldurun.", "Uyarı");
                return;
            }

            try
            {
                using (SqlConnection baglanti = bgl.Baglan())
                {
                    string sorgu = @"SELECT k.Kullaniciid,k.Eposta,r.Rolladi FROM kullanicilar k
                                   INNER JOIN roller r ON k.Rollid=r.Rollid
                                     WHERE k.Eposta=@eposta AND k.Sifre=@sifre";

                    using (SqlCommand komut = new SqlCommand(sorgu, baglanti))
                    {
                        komut.Parameters.AddWithValue("@eposta", txtEposta.Text.Trim());
                        komut.Parameters.AddWithValue("@sifre", txtSifre.Text.Trim());

                        using (SqlDataReader dr = komut.ExecuteReader())
                        {
                            if (dr.Read())
                            {
                                string rol = dr["Rolladi"].ToString();
                                string eposta = dr["Eposta"].ToString();
                                int kullaniciId = Convert.ToInt32(dr["Kullaniciid"]);

                                FrmAnaMenu anaMenu = new FrmAnaMenu(kullaniciId, eposta, rol);
                                anaMenu.Show();
                                this.Hide();
                            }
                            else
                            {
                                MessageBox.Show("E-posta veya şifre hatalı.", "Hata");

                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message, "Hata");
            }
        }
    }
}

