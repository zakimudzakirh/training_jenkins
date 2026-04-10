package demo;

public class CurrencyService {
    /**
     * Fungsi ini digunakan untuk mengkonversi nilai dari USD ke IDR
     * berdasarkan kurs yang diberikan
     */
    public static double convertUsdToIdr(double usd, double rate) {
        return usd * rate;
    }

}
