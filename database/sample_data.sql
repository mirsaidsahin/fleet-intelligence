-- Small FICTIONAL data set for trying the app on a new, empty database.
-- Run after schema.sql. Do not run it on a database that already has data: the fixed IDs would
-- collide and the transaction would not be committed.

START TRANSACTION;

INSERT INTO brands (BrandID, BrandName, Country) VALUES
  (1, 'Demo Trucks', 'Finland'), (2, 'Sample Motors', 'Sweden');

INSERT INTO garages (GarageID, City, Capacity) VALUES
  (1, 'Helsinki', 10), (2, 'Tampere', 8), (3, 'Oulu', 6);

INSERT INTO customers (CustomerID, CompanyName, ContactPerson, Phone, Address) VALUES
  (1, 'Example Foods', 'Contact One', '000-0001', 'Helsinki'),
  (2, 'Example Timber', 'Contact Two', '000-0002', 'Oulu');

INSERT INTO drivers (DriverID, FirstName, LastName, LicenseType, ExperienceYears, Phone, MentorID) VALUES
  (1, 'Demo', 'Driver One', 'CE', 12, '000-0101', NULL),
  (2, 'Demo', 'Driver Two', 'CE', 5, '000-0102', 1),
  (3, 'Demo', 'Driver Three', 'C', 2, '000-0103', 1);

INSERT INTO routes (RouteID, DepartureCity, ArrivalCity, DistanceKm, EstimatedHours, SpecialistDriverID) VALUES
  (1, 'Helsinki', 'Tampere', 180, 2.5, 1),
  (2, 'Tampere', 'Oulu', 490, 6.5, 2),
  (3, 'Helsinki', 'Turku', 170, 2.5, NULL);

INSERT INTO cargos (CargoID, CargoName, WeightKg, ValueEUR, DefaultRouteID) VALUES
  (1, 'Food pallets', 8000, 12000.00, 1), (2, 'Timber', 18000, 9000.00, 2);

INSERT INTO trucks (TruckID, BrandID, Model, ProductionYear, RequiredLicense, PlateNumber, Mileage, GarageID, AssignedDriverID) VALUES
  (1, 1, 'Demo 100', 2022, 'CE', 'DEMO-001', 120000, 1, 1),
  (2, 1, 'Demo 200', 2023, 'CE', 'DEMO-002', 80000, 2, 2),
  (3, 2, 'Sample 10', 2021, 'C', 'DEMO-003', 150000, 3, 3);

-- Dates are relative to today so the dashboard always has current work.
INSERT INTO jobs (JobID, TruckID, DriverID, CargoID, RouteID, StartDate, Status, EndDate, CustomerID, RevenueEUR) VALUES
  (1, 1, 1, 1, 1, NOW() - INTERVAL 40 DAY, 'Completed', NOW() - INTERVAL 40 DAY + INTERVAL 3 HOUR, 1, 900.00),
  (2, 2, 2, 2, 2, NOW() - INTERVAL 10 DAY, 'Completed', NOW() - INTERVAL 10 DAY + INTERVAL 7 HOUR, 2, 1600.00),
  (3, 1, 1, 1, 1, NOW() - INTERVAL 1 HOUR, 'In Transit', NULL, 1, 950.00),
  (4, 2, 2, 2, 2, NOW() + INTERVAL 1 DAY, 'Pending', NULL, 2, 1700.00);

COMMIT;
