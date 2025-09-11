*** Settings ***
Library    SeleniumLibrary
Library    String
Library    XML
Resource    ../Locators/HomePageLocators.robot

*** Variables ***
${URL}    https://www.makemytrip.com/
*** Keywords ***

Open The Browser and URL
    Open Browser    ${URL}    Chrome
    Maximize Browser Window
    Wait Until Element Is Visible    ${mmtLogo}    ${maxLimit}
    Wait Until Element Is Visible    ${CloseModal}    ${maxLimit}
    Click Element    ${CloseModal}
    
Select From City
    [Arguments]    ${city}
    Click Element    ${From}
    Wait Until Element Is Visible    ${FromCity}    ${maxLimit}

    Input Text    ${FromCity}    ${city}
    Wait Until Element Is Visible    ${FromAirport}
    Sleep    1s
    Click Element    ${FromAirport}
Select To City
    [Arguments]    ${city}
    Click Element    ${To}
    Wait Until Element Is Visible    ${ToCity}    ${maxLimit}
    Input Text    ${ToCity}    ${city}
    Wait Until Element Is Visible    ${ToAirport} 
    Sleep    1s
    Click Element    ${ToAirport}

Select Departure Date   
    [Arguments]    ${Date}
    ${locator}=    Replace String    ${DepartureDate}    dummy    ${Date} 
    Wait Until Element Is Visible    ${locator}    ${maxLimit}    
    Click Element    ${locator}

Search Records
    Wait Until Element Is Visible    ${SearchButton}    ${maxLimit}    
    Click Element    ${SearchButton}

Apply Cheapest Filter    
    Wait Until Element Is Visible    ${CheapestFilter}    ${maxLimit}
    Click Element    ${CheapestFilter}

Select First Flight Result    
    Wait Until Element Is Visible    ${FirstFlightResult}    ${maxLimit}
    Click Element    ${FirstFlightResultViewPrices}