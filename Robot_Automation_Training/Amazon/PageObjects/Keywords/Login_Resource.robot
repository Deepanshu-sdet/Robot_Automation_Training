*** Settings ***
Library    SeleniumLibrary
Library    XML
Library    String
Resource    ../Locators/LoginPageLocators.robot

*** Variables ***
${URL}   https://www.amazon.in/
${MobileNO}    8901495788
${Password}    Deepanshu@1234

*** Keywords ***


Open the Page
    Open Browser    ${URL}    Chrome   
    Maximize Browser Window

Validate Home Page
    Wait Until Element Is Visible    ${AccountsButton}
    Click Element    ${AccountsButton}   


Enter Credentials
    Wait Until Element Is Visible    ${Email/MnoInputTag} 
    Input Text    ${Email/MnoInputTag}     ${MobileNO}    
    Click Element    ${ContinueButton}
    Wait Until Element Is Visible    ${PasswordInputTag}
    Input Text    ${PasswordInputTag}    ${Password}
    Click Element    ${SignInButton}

Validate Login Page
    Wait Until Element Is Visible    ${HelloUser}    ${MaxLimit}
    Element Should Be Visible    ${HelloUser}
    Mouse Over    ${AccountsButton}     
    Element Should Be Visible    ${SignOut}

Open Url And Login Account
    Open the Page
    Validate Home Page
    Enter Credentials
    Validate Login Page

SignOut Account And Close Browser
    Wait Until Element Is Visible    ${AmazonLogo} 
    Click Element    ${AmazonLogo} 
    Wait Until Element Is Visible    ${AccountsButton}
    Mouse Over    ${AccountsButton}     
    Wait Until Element Is Visible    ${SignOut}     
    Click Element    ${SignOut} 
    Close Browser 
