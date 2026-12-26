using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Text;
using System.Web;

public static class DbHelper
{
    public static string ConnectionString
    {
        get
        {
            if (ConfigurationManager.ConnectionStrings["mufijaConnectionString"] != null)
            {
                return ConfigurationManager.ConnectionStrings["mufijaConnectionString"].ConnectionString;
            }
            return "Data Source=(local);Initial Catalog=project;Integrated Security=True";
        }
    }

    public static SqlConnection GetConnection()
    {
        return new SqlConnection(ConnectionString);
    }

    public static DataTable ExecuteQuery(string query, params SqlParameter[] parameters)
    {
        using (SqlConnection con = GetConnection())
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (parameters != null && parameters.Length > 0)
                {
                    cmd.Parameters.AddRange(parameters);
                }
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    return dt;
                }
            }
        }
    }

    public static int ExecuteNonQuery(string query, params SqlParameter[] parameters)
    {
        using (SqlConnection con = GetConnection())
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (parameters != null && parameters.Length > 0)
                {
                    cmd.Parameters.AddRange(parameters);
                }
                con.Open();
                return cmd.ExecuteNonQuery();
            }
        }
    }

    public static object ExecuteScalar(string query, params SqlParameter[] parameters)
    {
        using (SqlConnection con = GetConnection())
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (parameters != null && parameters.Length > 0)
                {
                    cmd.Parameters.AddRange(parameters);
                }
                con.Open();
                return cmd.ExecuteScalar();
            }
        }
    }

    // =========================================================================
    // DYNAMIC SITE SETTINGS (CMS)
    // =========================================================================
    public static Dictionary<string, string> GetAllSettings()
    {
        var dict = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
        try
        {
            DataTable dt = ExecuteQuery("SELECT setting_key, setting_value FROM site_settings");
            foreach (DataRow row in dt.Rows)
            {
                string key = row["setting_key"] != DBNull.Value ? row["setting_key"].ToString() : "";
                string val = row["setting_value"] != DBNull.Value ? row["setting_value"].ToString() : "";
                if (!string.IsNullOrEmpty(key))
                {
                    dict[key] = val;
                }
            }
        }
        catch
        {
            // Fallback gracefully if table not yet initialized
        }
        return dict;
    }

    public static string GetSetting(string key, string fallback = "")
    {
        try
        {
            if (HttpContext.Current != null)
            {
                var cacheKey = "__voyage_site_settings__";
                var settings = HttpContext.Current.Items[cacheKey] as Dictionary<string, string>;
                if (settings == null)
                {
                    settings = GetAllSettings();
                    HttpContext.Current.Items[cacheKey] = settings;
                }
                string value;
                if (settings.TryGetValue(key, out value) && !string.IsNullOrWhiteSpace(value))
                {
                    return value;
                }
                return fallback;
            }
            object res = ExecuteScalar("SELECT setting_value FROM site_settings WHERE setting_key = @k",
                new SqlParameter("@k", key));
            if (res != null && res != DBNull.Value && !string.IsNullOrWhiteSpace(res.ToString()))
            {
                return res.ToString();
            }
        }
        catch
        {
        }
        return fallback;
    }

    public static void SaveSetting(string key, string value)
    {
        string sql = @"IF EXISTS (SELECT 1 FROM site_settings WHERE setting_key = @k)
                           UPDATE site_settings SET setting_value = @v WHERE setting_key = @k
                       ELSE
                           INSERT INTO site_settings (setting_key, setting_value) VALUES (@k, @v)";
        ExecuteNonQuery(sql,
            new SqlParameter("@k", key),
            new SqlParameter("@v", value ?? ""));
        if (HttpContext.Current != null)
        {
            HttpContext.Current.Items.Remove("__voyage_site_settings__");
        }
    }

    public static int GetTableCount(string tableName)
    {
        try
        {
            // Whitelist allowed table names for safety
            var allowed = new HashSet<string>(StringComparer.OrdinalIgnoreCase)
            {
                "service", "booking", "contact", "feedback", "galary",
                "event", "hotels", "hero_slides", "coupons", "team_members",
                "faqs", "subscribers", "admin"
            };
            if (!allowed.Contains(tableName)) return 0;
            object res = ExecuteScalar("SELECT COUNT(*) FROM [" + tableName + "]");
            return res != null && res != DBNull.Value ? Convert.ToInt32(res) : 0;
        }
        catch
        {
            return 0;
        }
    }

    // =========================================================================
    // IMAGE & FORMATTING HELPERS
    // =========================================================================
    public static string ResolveImageUrl(object imgObj)
    {
        const string fallbackUrl = "https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?auto=format&fit=crop&w=900&q=80";
        if (imgObj == null || imgObj == DBNull.Value)
        {
            return fallbackUrl;
        }

        string img = imgObj.ToString().Trim();
        if (string.IsNullOrEmpty(img))
        {
            return fallbackUrl;
        }

        if (img.StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
            img.StartsWith("https://", StringComparison.OrdinalIgnoreCase))
        {
            return img;
        }

        if (img.StartsWith("~/"))
        {
            string rel = img.Substring(2);
            if (rel.StartsWith("images", StringComparison.OrdinalIgnoreCase) && !rel.StartsWith("images/", StringComparison.OrdinalIgnoreCase))
            {
                rel = "images/" + rel.Substring(6);
            }
            return VirtualPathUtility.ToAbsolute("~/" + rel);
        }

        if (!img.StartsWith("/"))
        {
            if (img.StartsWith("images", StringComparison.OrdinalIgnoreCase) && !img.StartsWith("images/", StringComparison.OrdinalIgnoreCase))
            {
                img = "images/" + img.Substring(6);
            }
            else if (!img.StartsWith("images/", StringComparison.OrdinalIgnoreCase))
            {
                img = "images/" + img;
            }
            return VirtualPathUtility.ToAbsolute("~/" + img);
        }

        return img;
    }

    public static decimal ParseMoney(object amount)
    {
        if (amount == null || amount == DBNull.Value) return 0m;
        string str = amount.ToString().Trim().Replace("₹", "").Replace("Rs.", "").Replace("Rs", "").Replace(",", "").Trim();
        decimal val;
        if (decimal.TryParse(str, NumberStyles.Any, CultureInfo.InvariantCulture, out val))
        {
            return val;
        }
        if (decimal.TryParse(str, out val))
        {
            return val;
        }
        return 0m;
    }

    public static string FormatCurrency(object amount)
    {
        if (amount == null || amount == DBNull.Value) return "₹ 0";
        string raw = amount.ToString().Trim();
        if (string.IsNullOrEmpty(raw)) return "₹ 0";
        decimal val = ParseMoney(raw);
        if (val > 0 || raw == "0")
        {
            return "₹ " + val.ToString("N0", CultureInfo.CreateSpecificCulture("en-IN"));
        }
        return "₹ " + raw;
    }

    public static string GetDiscountedPrice(object costObj, object discountPctObj)
    {
        decimal cost = ParseMoney(costObj);
        int pct = 0;
        if (discountPctObj != null && discountPctObj != DBNull.Value)
        {
            int.TryParse(discountPctObj.ToString(), out pct);
        }
        if (pct > 0 && pct < 90)
        {
            decimal finalPrice = Math.Round(cost * (100 - pct) / 100m);
            return FormatCurrency(finalPrice);
        }
        return FormatCurrency(cost);
    }

    public static bool HasDiscount(object discountPctObj)
    {
        if (discountPctObj == null || discountPctObj == DBNull.Value) return false;
        int pct = 0;
        int.TryParse(discountPctObj.ToString(), out pct);
        return pct > 0;
    }

    public static string RenderStars(object ratingObj)
    {
        double r = 5;
        if (ratingObj != null && ratingObj != DBNull.Value)
        {
            double.TryParse(ratingObj.ToString(), out r);
        }
        int rounded = (int)Math.Round(Math.Max(1, Math.Min(5, r)));
        return new string('\u2605', rounded) + new string('\u2606', 5 - rounded);
    }

    public static string RenderStarsHtml(object ratingObj)
    {
        double r = 5;
        if (ratingObj != null && ratingObj != DBNull.Value)
        {
            double.TryParse(ratingObj.ToString(), out r);
        }
        if (r <= 0) r = 5;
        r = Math.Max(1, Math.Min(5, r));
        var sb = new StringBuilder();
        for (int i = 1; i <= 5; i++)
        {
            if (r >= i)
                sb.Append("<i class=\"fa-solid fa-star\"></i>");
            else if (r >= i - 0.5)
                sb.Append("<i class=\"fa-solid fa-star-half-stroke\"></i>");
            else
                sb.Append("<i class=\"fa-regular fa-star\"></i>");
        }
        return sb.ToString();
    }

    public static string StatusBadgeClass(object statusObj)
    {
        string s = statusObj != null && statusObj != DBNull.Value ? statusObj.ToString().Trim().ToLower() : "";
        if (s == "confirmed") return "badge-confirmed";
        if (s == "cancelled") return "badge-cancelled";
        if (s == "completed") return "badge-completed";
        return "badge-pending";
    }

    public static string SafeHtml(object obj)
    {
        if (obj == null || obj == DBNull.Value) return "";
        return HttpUtility.HtmlEncode(obj.ToString());
    }

    public static string SafeAttr(object obj)
    {
        if (obj == null || obj == DBNull.Value) return "";
        return HttpUtility.HtmlAttributeEncode(obj.ToString());
    }

    public static string SafeJs(object obj)
    {
        if (obj == null || obj == DBNull.Value) return "";
        return HttpUtility.JavaScriptStringEncode(obj.ToString());
    }

    public static string SafeFirstChar(object obj, string fallback = "V")
    {
        if (obj == null || obj == DBNull.Value) return fallback;
        string s = obj.ToString().Trim();
        return s.Length > 0 ? s.Substring(0, 1).ToUpper() : fallback;
    }

    public static string ToCsvField(object obj)
    {
        if (obj == null || obj == DBNull.Value) return "\"\"";
        string s = obj.ToString().Replace("\"", "\"\"").Replace("\r", " ").Replace("\n", " ");
        return "\"" + s + "\"";
    }
}
