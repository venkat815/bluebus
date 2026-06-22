package com.bluebus.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.stereotype.Service;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.HashMap;
import java.util.Map;

@Service
public class WeatherService {

    // Sign up free at https://openweathermap.org/api — replace with your key
    private static final String API_KEY = "YOUR_OPENWEATHERMAP_API_KEY";
    private static final String BASE_URL = "https://api.openweathermap.org/data/2.5/weather";

    @SuppressWarnings("deprecation")
	public Map<String, String> getWeather(String city) {
        Map<String, String> weatherData = new HashMap<>();
        try {
            String urlStr = BASE_URL + "?q=" + city + "&appid=" + API_KEY + "&units=metric";
            URL url = new URL(urlStr);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.setConnectTimeout(5000);
            conn.setReadTimeout(5000);

            if (conn.getResponseCode() == 200) {
                BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream()));
                StringBuilder sb = new StringBuilder();
                String line;
                while ((line = br.readLine()) != null) sb.append(line);
                br.close();

                ObjectMapper mapper = new ObjectMapper();
                JsonNode root = mapper.readTree(sb.toString());

                weatherData.put("city", root.path("name").asText());
                weatherData.put("temperature", String.format("%.1f", root.path("main").path("temp").asDouble()));
                weatherData.put("condition", root.path("weather").get(0).path("description").asText());
                weatherData.put("humidity", root.path("main").path("humidity").asText() + "%");
                weatherData.put("status", "ok");
            } else {
                weatherData.put("status", "unavailable");
            }
            conn.disconnect();
        } catch (Exception e) {
            weatherData.put("status", "unavailable");
        }
        return weatherData;
    }
}