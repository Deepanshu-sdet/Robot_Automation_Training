*** Settings ***
Library    SeleniumLibrary
Resource    ../PageObjects/Keywords/HomePage.robot

*** Test Cases ***

Verify Health Insurance
    Open Browser And URL
    Select Health Insurance
    Select Self
    Select Age    
    Select City
    Enter Full Name And Mobile
    Select None Of These
    # Sleep    1000s