*** Settings ***
Library    SeleniumLibrary
Resource    ../PageObjects/Keywords/HomePage.robot


*** Test Cases ***

Verify User Can Search Flights
    [Tags]    T1
    Open The Browser and URL 
    Select From City    DELHI
    Select To City    HYDERABAD
    Select Departure Date    Mon Sep 15 2025 
    Search Records 
    Apply Cheapest Filter
    Select First Flight Result   
    Sleep    100s 
