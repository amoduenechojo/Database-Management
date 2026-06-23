Use Lagos_Rides; 

CREATE Table top_five_highest_drivers_in_lagos(
SELECT DriverID, Name, Rating, TotalRides
FROM Drivers
ORDER BY Rating DESC
LIMIT 5
);


CREATE Table riders_with_more_than_five_rides_in_the_last_30_days(
SELECT RiderID, Fare, Average_fare
FROM Riders,
JOIN Rides,
)

 