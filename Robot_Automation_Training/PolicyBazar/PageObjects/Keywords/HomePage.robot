*** Settings ***
Library    SeleniumLibrary
Library    CommonUtility
Resource    ../Locators/HomePageLocators.robot

*** Variables ***
${URL}    https://www.policybazaar.com
*** Keywords ***

Open Browser And URL
    Open Browser    ${URL}    Chrome
    Maximize Browser Window
    # Wait Until Element Is Visible    ${HealthInsurance}    ${MaxLimit}

Select Health Insurance
    Wait Until Element Is Visible    ${HealthInsurance}    ${MaxLimit}
    Click Element    ${HealthInsurance}

Select Self
    # Wait Until Element Is Visible    ${Self}
    # Mouse Over    ${Self}
    # Click Element    ${Self}
    # Sleep    3s
    Wait Until Element Is Visible    ${ContinueButton1}
    Click Element    ${ContinueButton1}
Select City
    Wait Until Element Is Visible    ${City}    
    Input Text    ${City}    Noida
    Click Element    ${ContinueButton3}

Select Age    
    Wait Until Element Is Visible    ${CousmersAge}
    Click Element    ${CousmersAge} 
    Wait Until Element Is Visible    ${Age18} 
    Click Element    ${Age18}
    Click Element    ${ContinueButton2} 

Enter Full Name And Mobile
    Wait Until Element Is Visible    ${FullName}
    Input Text    ${FullName}    Deep1
    Wait Until Element Is Visible    ${Mobile}
    Input Text    ${Mobile}    9100110011
    Click Element    ${ContinueButton4} 

Select None Of These
    Wait Until Element Is Visible    ${NoneOfThese}    ${MaxLimit}
    Click Element    ${NoneOfThese}