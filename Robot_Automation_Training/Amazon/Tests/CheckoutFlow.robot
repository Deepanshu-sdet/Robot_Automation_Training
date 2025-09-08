*** Settings ***
Library    SeleniumLibrary
Resource    ../PageObjects/Keywords/Login_Resource.robot
Resource    ../PageObjects/Keywords/Product_Resource.robot
Resource    ../PageObjects/Keywords/Home_Resource.robot
Resource    ../PageObjects/Keywords/Cart_Resource.robot
Resource    ../PageObjects/Keywords/BestSeller_Resource.robot

*** Variables ***
${ProductName}    WF-C510 Wireless Bluetooth Earbuds with Mic, TWS, in Ear, Ambient Sound Mode, Small and Comfortable, IPX4, Quick Charge, Multipoint Connectivity, Customized EQ, Up to 22 Hours Battery- Black

*** Test Cases ***

Verify User Is Able To Login Successfully
    [Tags]    T1
    Open Url And Login Account
    SignOut Account And Close Browser

Verify User Can Search A Product
    [Tags]    T2
    Open Url And Login Account
    Search Product    ${ProductName}
    Verify Search Product Is Displayed    ${ProductName}
    SignOut Account And Close Browser

Verify User Can Add Product To Cart
    [Tags]    T3
    Open Url And Login Account
    Search Product    ${ProductName}
    Verify Search Product Is Displayed    ${ProductName}
    Expand The Product     ${ProductName}
    Verify Product Description    ${PRODUCT_WF-C510}
    Add To Cart
    Navigate To Cart
    Verify Product Is Added To Cart     ${ProductName} 
    Proceed To Buy Product From Cart
    SignOut Account And Close Browser

Verify User Can Change Shipping Address
    [Tags]    T4
    Open Url And Login Account
    Search Product    ${ProductName}
    Verify Search Product Is Displayed    ${ProductName}
    Expand The Product     ${ProductName}
    Verify Product Description    ${PRODUCT_WF-C510}
    Add To Cart
    Navigate To Cart
    Verify Product Is Added To Cart     ${ProductName} 
    Proceed To Buy Product From Cart
    Change Shipping Address
    Add New Delivery Address    ${AddressDetails}

Find Product With Highest Price
    [Tags]    T5
    Open Url And Login Account 
    Search Product    iPhone 16
    Get Product With Highest Price    iPhone 16     
    Add To Cart
    Navigate To Cart
    Verify Product Is Added To Cart     iPhone 16 
    Proceed To Buy Product From Cart
    SignOut Account And Close Browser

Verify Mobile Section And BrandCheckbox Features 
    [Tags]    T6 
    Open Url And Login Account  
    Verify Mobile Section and its Cataegories
    Capture Categories
    Select The Brand    Apple 
    Verify The Products Are Of Selected Brand    Apple
    SignOut Account And Close Browser

Search Products And Update Their Price In Xls File
    [Tags]    T7 
    Open Url And Login Account
    ${prod}=    Get Product Name From Xls File
    Get Price Of The Products And Save In Xls File   ${prod}  
    SignOut Account And Close Browser 

Verify New Realse Section 
    [Tags]   T8
    Open Url And Login Account    
    Navigate to New Realse Section 
    Get Best Selling Product Data
    SignOut Account And Close Browser 
       
