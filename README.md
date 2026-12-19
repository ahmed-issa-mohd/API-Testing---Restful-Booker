# API Testing - Restful Booker

![API Tests](https://github.com/ahmed-issa-mohd/API-Testing---Restful-Booker/actions/workflows/api-tests.yml/badge.svg)

API testing automation project using Postman, Newman, and GitHub Actions.

## Project Overview

This project demonstrates API testing and automation using the Restful Booker API.

The test suite covers booking creation, retrieval, updates, deletion, and negative scenarios.

## Tools & Technologies

- Postman
- Newman
- JavaScript (Postman Test Scripts)
- Git & GitHub
- GitHub Actions
- HTML Extra Reporter

## Test Coverage

- Get All Bookings
- Create Booking
- Get Booking By ID
- Update Booking
- Partial Update Booking
- Delete Booking
- Get Non-Existing Booking
- Get Booking IDs

## Test Data

Data-driven testing is implemented using a CSV file with 3 iterations.

## Test Execution

Tests run automatically through GitHub Actions whenever changes are pushed to the `main` branch.

Manual execution is also supported through the GitHub Actions interface.

## Test Reports

Newman generates an HTML report after each execution.

GitHub Actions uploads the report as a downloadable artifact.

## Repository

[API Testing - Restful Booker](https://github.com/ahmed-issa-mohd/API-Testing---Restful-Booker)
