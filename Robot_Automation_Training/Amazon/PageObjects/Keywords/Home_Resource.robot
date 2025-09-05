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
${productfilepath}    C:\\Users\\deepanshu\\Desktop\\Automation_Training\\Amazon\\TestData\\Products.xlsx
*** Keywords ***

Verify Mobile Section and its Cataegories
    Wait Until Element Is Visible    ${Menu}
    Click Element    ${Menu}
    Wait Until Page Contains Element    ${MobileTab}
    Wait Until Element Is Visible    ${MobileTab}    ${MaxLimit}
    Scroll Element Into View    ${MobileTab}     
    Click Element    ${MobileTab}
    Wait Until Element Is Visible    ${AllMobiles}
    ${element}=    Get WebElement    ${AllMobiles}    
    Execute JavaScript    arguments[0].click();    ARGUMENTS    ${element}

Navigate to New Realse Section
    Wait Until Element Is Visible    ${Menu}
    Click Element    ${Menu}
    Wait Until Element Is Visible    ${NewRealseTab} 
    Click Element    ${NewRealseTab}
    Wait Until Element Is Visible    ${HotReleases}

Get Data From Carousel
    ${carousels}=    Get WebElements    ${CAROUSEL_LOCATOR}
    ${all_data}=     Create Dictionary
    FOR    ${element}    IN    @{carousels}
        Log    ${element}
        ${link}    
        
    END

Select The Brand 
    [Arguments]    ${brand}
    ${locator}    Replace String    ${BrandCheckbox}    Name    ${brand} 
    Wait Until Element Is Visible    ${locator}    ${MaxLimit}
    Scroll Element Into View    ${locator}    
    Click Element    ${locator}

Verify The Products Are Of Selected Brand
    [Arguments]    ${brand}
    Wait Until Element Is Visible    ${SearchedProducts}    ${MaxLimit}
    @{elements}=    Get WebElements    ${SearchedProducts}  
    FOR    ${element}    IN    @{elements}
        ${text}=    Get Text    ${SearchedProducts} 
        ${Sponsored}=    Get Element Attribute    ${SearchedProductsSponsered}    aria-label
        ${is_not_sponsored}=    Run Keyword And Return Status    Should Not Contain    ${Sponsored}    Sponsored 

        IF    ${is_not_sponsored}    
                Should Contain    ${text}    ${brand}
        END
    END  
   
Capture Categories
    @{CategoriesList}=    Create List   
    @{elements}=    Get WebElements    ${Categories}

    FOR    ${element}    IN    @{elements}
        ${text}=    Get Text    ${element}
        Append To List    ${CategoriesList}     ${text}
        
    END
    Log    ${CategoriesList}
    Lists Should Be Equal    ${CategoriesInAllMobile}    ${CategoriesList}
