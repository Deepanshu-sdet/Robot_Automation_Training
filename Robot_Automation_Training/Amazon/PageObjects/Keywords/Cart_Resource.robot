*** Settings ***
Library    SeleniumLibrary
Library    XML
Library    String
Library    Collections
Library     ExcelLibrary
Library    ../../Utilites/XlsReader.py
Resource    ../Locators/LoginPageLocators.robot
Resource    ../Locators/ProductPageLocators.robot

*** Keywords ***

Add To Cart
    Wait Until Page Contains Element    ${AddToCartButton}    ${MaxLimit}
    Scroll Element Into View    ${AddToCartButton}
    Click Element    ${AddToCartButton}
    Wait Until Element Is Visible    ${CloseButton}    ${MaxLimit}
    Click Element    ${CloseButton}
    Sleep    20s

Navigate To Cart
    Wait Until Element Is Visible    ${NavigateToCartButton}    ${MaxLimit}
    Scroll Element Into View    ${NavigateToCartButton}
    Click Element    ${NavigateToCartButton} 
   
Verify Product Is Added To Cart 
    [Arguments]    ${ProductName}
    ${locator}    Replace String    ${ProductLocatorAtCart}    Name    ${ProductName}
    Page Should Contain Element    ${locator} 

Proceed To Buy Product From Cart
    Wait Until Element Is Visible    ${ProceedToBuy}  
    Click Element    ${ProceedToBuy}      

Change Shipping Address
    Wait Until Element Is Visible    ${ChangeShipAddress}
    Click Element    ${ChangeShipAddress}
    
Add New Delivery Address
    [Arguments]    ${Address}
    Wait Until Element Is Visible    ${AddNewAddress} 
    Click Element    ${AddNewAddress}
    Wait Until Element Is Visible    ${FullName}
    Input Text    ${FullName}    ${AddressDetails}[FullName]
    Input Text    ${PhoneNumber}    ${AddressDetails}[PhoneNumber]
    Input Text    ${PostalCode}    ${AddressDetails}[PostalCode]
    Input Text    ${AddressLine1}    ${AddressDetails}[AddressLine1]
    Input Text    ${AddressLine2}    ${AddressDetails}[AddressLine2]
    Input Text    ${AddressCity}    ${AddressDetails}[AddressCity]
    Click Element    ${AddressState} 
    ${locator}    Replace String    ${State}    state    ${AddressDetails}[State]
    Click Element    ${locator}
    Wait Until Keyword Succeeds    5x    1s    Click Element    ${UseThisAddress}
    Wait Until Element Is Not Visible    ${UseThisAddress}    ${MaxLimit}

Verify Delivery Address
    [Arguments]    ${Address}
    Wait Until Element Is Visible    ${DeliveryAddress}
    ${ADDRESS}=    Get Text    ${DeliveryAddress}
    @{address_list}=    Split String    ${ADDRESS}    ,
    Log    ${address_list}
    Should Be Equal    ${address_list[0]}    ${Address}[AddressLine1]+${Address}[AddressLine2]
    Should Be Equal    ${address_list[1]}    ${Address}[AddressCity]
    Should Be Equal    ${address_list[2]}    ${Address}[State]
    Should Match Regexp    ${address_list[3]}    ^\d{6}$    # Postal code
    Should Be Equal    ${address_list[4]}    India

    ${AddressName}=    Get Text    ${DeliveryName} 
    Should Contain    ${AddressName}     ${Address}[FullName]

