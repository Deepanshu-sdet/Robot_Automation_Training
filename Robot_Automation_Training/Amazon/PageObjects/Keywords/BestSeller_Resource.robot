*** Settings ***
Library    SeleniumLibrary
Library    XML
Library    String
Library    Collections
Library     ExcelLibrary
Library    ../../Utilites/XlsReader.py
Library    OperatingSystem
Resource    ../Locators/LoginPageLocators.robot
Resource    ../Locators/ProductPageLocators.robot
Resource    ../Locators/BestsellerLocators.robot

*** Variables ***
${productfilepath}    C:\\Users\\deepanshu\\Desktop\\Automation_Training\\Amazon\\TestData\\Products.xlsx
${OUTPUT_JSON}    C:\\Users\\deepanshu\\Desktop\\Amazon_Automatiom\\Robot_Automation_Training\\Amazon\\TestData\\BestSellers.json
*** Keywords ***

Get Best Selling Product Data
    Wait Until Element Is Visible     ${BestSellingCategory}    ${MaxLimit}
    @{BestSellingCategoryList}=    Create List
    @{Elements}=    Get WebElements    ${BestSellingCategory}
    FOR    ${element}    IN    @{Elements}
        ${text}=    Get Text    ${element}
        Append To List    ${BestSellingCategoryList}    ${text}
        Log    ${BestSellingCategoryList}    
    END    
    &{Main}=    Create Dictionary    
    Get Best Selling Product of Categories     ${BestSellingCategoryList}


Get Best Selling Product of Categories
    [Arguments]    ${List}
    &{Main}=    Create Dictionary   
    FOR    ${element1}    IN    @{List}
        
        # &{ProductNamesAndRatings}=    Create Dictionary   
        ${NameLocator}=    Replace String    ${BestSellingProductName}     Category    ${element1}
        ${RatingLocator}=    Replace String    ${BestSellingProductRating}     Category    ${element1}
        ${PriceLocator}=    Replace String    ${BestSellingProductPrice}     Category    ${element1}

        @{ProductNamesOfCategory}=    Get WebElements    ${NameLocator} 
        @{ProductRatingOfCategory}=    Get WebElements    ${RatingLocator} 
        @{ProductPriceOfCategory}=    Get WebElements    ${PriceLocator} 
        ${Length}=    Get Length    ${ProductNamesOfCategory} 
        @{PNameList}=    Create List
        Log    ${element1}
        FOR    ${index}    IN RANGE    0     ${Length}
            &{ProductNamesAndRatings}=    Create Dictionary  
            
            ${NameElement}    Set Variable   ${ProductNamesOfCategory}[${index}]
            ${name}=    Get Text     ${NameElement} 
            Set To Dictionary    ${ProductNamesAndRatings}    Product${index}    ${name}
           
            ${RatingElement}    Set Variable   ${ProductRatingOfCategory}[${index}]
            ${Rating}=    Get Text     ${RatingElement} 
            Set To Dictionary    ${ProductNamesAndRatings}    Rating${index}    ${Rating}
            
            ${Status}=    Run Keyword And Return Status    Get From List    ${ProductPriceOfCategory}    ${index}
            IF  ${Status}
                ${PriceElement}    Set Variable   ${ProductPriceOfCategory}[${index}]
                ${Price}=    Get Text     ${PriceElement} 
                Set To Dictionary    ${ProductNamesAndRatings}    Price${index}    ${Price}
            END
            
            Append To List    ${PNameList}    ${ProductNamesAndRatings} 
  
            Log    ${name}
        END
        
        Set To Dictionary    ${Main}    ${element1}    ${PNameList}

    END
    Log    ${Main}
    ${json_string}=    Evaluate    json.dumps(${Main}, indent=4)    modules=json
    Create File    ${OUTPUT_JSON}    ${json_string}
    Log    ✅ Product data saved to ${OUTPUT_JSON}
