*** Settings ***
Library    SeleniumLibrary
Library    XML
Library    String
Library    Collections
Library     ExcelLibrary
Library    ../../Utilites/XlsReader.py
Resource    ../Locators/LoginPageLocators.robot
Resource    ../Locators/ProductPageLocators.robot

*** Variables ***
${productfilepath}    C:\\Users\\deepanshu\\Desktop\\Amazon_Automatiom\\Robot_Automation_Training\\Amazon\\TestData\\Products.xlsx
*** Keywords ***

Search Product
    [Arguments]    ${ProductName}
    Wait Until Element Is Visible    ${SearchBox} 
    Clear Element Text    ${SearchBox} 
    Input Text    ${SearchBox}     ${ProductName}
    Click Element    ${SearchButton}

Verify Search Product Is Displayed
    [Arguments]    ${ProductName}
    ${locator}    Replace String    ${ProductLocator}    Name    ${ProductName}
    Wait Until Element Is Visible     ${locator}    ${MaxLimit}
    Page Should Contain Element    ${locator}  
    Scroll Element Into View    ${locator}    

Expand The Product
    [Arguments]    ${ProductName}
    ${locator}    Replace String    ${ProductLocator}    Name    ${ProductName} 
    Wait Until Element Is Visible    ${locator}    ${MaxLimit}
    Scroll Element Into View    ${locator}    
    Click Element    ${locator}
    # ${handles}=    Get Window Handles
    Switch Window    NEW
 
Verify Product Description    
    [Arguments]    ${ProductName}
    Wait Until Element Is Visible    ${ProductTitle}    ${MaxLimit}
    ${name}=     Get Text    ${ProductTitle}
    ${stock}=     Get Text    ${InStock}
    ${price}=     Get Text    ${ProductPrice}
    Should Be Equal     ${name}    ${ProductName}[name]
    &{actual}=  Create Dictionary    name=${name}    stock=${stock}    price=${price}
    Dictionaries Should Be Equal     ${ProductName}    ${actual}

Get Product With Highest Price 
    [Arguments]    ${productname}
    ${locator}    Replace String    ${PriceListOfProducts}    Name    ${productname}
    @{PriceList}=    Create List
    @{elements}=    Get WebElements    ${locator}
    FOR    ${el}    IN    @{elements}
        ${text}=    Get Text    ${el}
        ${text}=    Replace String    ${text}    ,    ${EMPTY}
        ${num}=    Convert To Number     ${text}
        Append To List    ${PriceList}    ${num}  
    END

    # Find max price
    ${max_price}=    Evaluate    max(${PriceList})

    # Find index of max price (0-based)
    ${index}=    Evaluate    ${PriceList}.index(${max_price})
    
    ${locator}    Replace String    ${ProductList}    Name    ${productname}
    Wait Until Page Contains Element    ${locator}
    # Wait Until Element Is Visible    ${locator}    ${MaxLimit}
    @{products}=   Create List
    @{elements}=    Get WebElements    ${locator}  
    FOR    ${element}    IN    @{elements}
        Append To List    ${products}    ${element}  
    END  
    
    # Select the highest price element
    ${locator}=    Get From List    ${products}    ${index}
    # ${locator}=   Evaluate     ${products[${index}]}
    Scroll Element Into View    ${locator}
    Click Element    ${locator}
    Switch Window    NEW

Get Product Price
    Wait Until Element Is Visible    ${ProductPrice}    ${MaxLimit}
    ${price}=     Get Text    ${ProductPrice}
    RETURN    ${price}    

 Get Product Name From Xls File
    ${product}=    Read Excel Data       ${productfilepath}    Product Name
    RETURN       ${product}

Get Price Of The Products And Save In Xls File
    [Arguments]    ${Products}
    ${len}=    Get Length    ${Products}
    @{PriceList}    Create List
    FOR    ${index}    IN RANGE    0    ${len}
        ${items}=    Get From List    ${Products}    ${index}
        Search Product     ${items}
        Expand The Product     ${items}
        ${price}=    Get Product Price
        # Should Be Equal    ${price}    ${ProductAndPrices}[${items}]
        Append To List    ${PriceList}    ${price}
        Write Price To Excel    ${productfilepath}    ${index}    ${price}    
        Log    ${price}    
    END     
    @{UpdatedPriceInXls}=    Read Excel Data       ${productfilepath}    Price   
    Lists Should Be Equal    ${UpdatedPriceInXls}    ${PriceList}
