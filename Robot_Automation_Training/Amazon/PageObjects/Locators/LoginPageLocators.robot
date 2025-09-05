*** Variables ***
${AccountsButton}    //span[contains(text(),"Account & Lists")]
${Email/MnoInputTag}   //*[@id="ap_email_login"]
${PasswordInputTag}    //*[@id="ap_password"]
${ContinueButton}    //*[@id="continue"]
${SignInButton}   //*[@id="signInSubmit"]
${HelloUser}    //*[contains(text(),"Hello, Deepanshu")]
${SignOut}    //span[contains(text(),"Sign Out")]
${Menu}    //*[@id="nav-hamburger-menu"]
${MobileTab}    //*[text()="Mobiles, Computers"]
${NewRealseTab}   //div[@id="hmenu-content"]/descendant::a[text()="Bestsellers"]
${AllMobiles}    //section[@aria-labelledby="Mobiles, Tablets & More"]/descendant::li[1]/a
${HotReleases}    //h1[@id="zg_banner_text"] 
${AmazonLogo}    //a[@id="nav-logo-sprites"]
${CAROUSEL_LOCATOR}    //ol[@class="a-carousel"]
${BrandCheckbox}    //input[@aria-labelledby="Name"]/following-sibling::i

${Categories}    //h1[contains(text(),"Category")]/parent::div/parent::div//a/span[normalize-space(text())!='']
@{CategoriesInAllMobile}    Electronics    Mobile Accessories    Mobile Broadband Devices    Smartphones & Basic Mobiles    Smartwatches