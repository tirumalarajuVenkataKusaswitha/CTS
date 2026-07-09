def forecast_value(current_value, growth_rate, years):
    # Base case
    if years == 0:
        return current_value

    # Recursive case
    return forecast_value(
        current_value * (1 + growth_rate),
        growth_rate,
        years - 1
    )


# Driver Code

initial_value = 10000      # Initial investment
growth_rate = 0.10         # 10% annual growth
years = 5

future_value = forecast_value(initial_value, growth_rate, years)

print("Initial Investment: ₹", initial_value)
print("Annual Growth Rate:", growth_rate * 100, "%")
print("Forecast Period:", years, "years")
print("Predicted Future Value: ₹{:.2f}".format(future_value))