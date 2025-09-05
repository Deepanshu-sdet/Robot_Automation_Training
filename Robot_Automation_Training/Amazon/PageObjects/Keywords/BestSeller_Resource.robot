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
