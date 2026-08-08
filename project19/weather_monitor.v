module weather_monitor (
    input  [7:0] temperature,
    input  [7:0] humidity,
    input        rain,
    input  [7:0] wind_speed,

    output reg   high_temp_alert,
    output reg   high_humidity_alert,
    output reg   rain_alert,
    output reg   high_wind_alert,
    output reg   weather_alert
);

always @(*) begin

    // Default values
    high_temp_alert = 0;
    high_humidity_alert = 0;
    rain_alert = 0;
    high_wind_alert = 0;
    weather_alert = 0;

    // Temperature monitoring
    if (temperature > 8'd40)
        high_temp_alert = 1;

    // Humidity monitoring
    if (humidity > 8'd80)
        high_humidity_alert = 1;

    // Rain monitoring
    if (rain == 1)
        rain_alert = 1;

    // Wind speed monitoring
    if (wind_speed > 8'd60)
        high_wind_alert = 1;

    // Overall weather alert
    if ((temperature > 8'd40) ||
        (humidity > 8'd80) ||
        (rain == 1) ||
        (wind_speed > 8'd60))
        weather_alert = 1;
end

endmodule