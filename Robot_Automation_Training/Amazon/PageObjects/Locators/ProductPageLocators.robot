*** Variables ***
${SearchBox}    //*[@id="twotabsearchtextbox"]
${SearchButton}    //*[@id="nav-search-submit-button"]
# ${AddToCartButton}    //*[@id="add-to-cart-button"]
${AddToCartButton}   //div[@id="desktop_qualifiedBuyBox"]/descendant::*[@id="add-to-cart-button"]
${NavigateToCartButton}    //*[@id="nav-cart"]
${ProductLocator}    //*[@data-component-type="s-search-result"]//span[contains(text(),"Name")]
${ProductLocatorAtCart}    //span[contains(text(),"Name")]
${CloseButton}    //*[@class="a-link-normal attach-close-button"]  
${MaxLimit}    30s 
${ProceedToBuy}    //*[@name="proceedToRetailCheckout"]
${ProductTitle}    (//*[@id="productTitle"])[1]
${InStock}    //*[@id="availability"]//span
${BuyNowButton}    //*[@id="buy-now-button"]
${ProductPrice}    //*[@id="corePriceDisplay_desktop_feature_div"]//span[@class="a-price-whole"]   
${ChangeShipAddress}    //*[@data-csa-c-slot-id="checkout-change-shipaddressselect"]
${AddNewAddress}    //*[@id="add-new-address-desktop-sasp-tango-link"]
${FullName}    //*[@id="address-ui-widgets-enterAddressFullName"]
${PhoneNumber}    //*[@id="address-ui-widgets-enterAddressPhoneNumber"]
${PostalCode}    //*[@id="address-ui-widgets-enterAddressPostalCode"]
${AddressLine1}    //*[@id="address-ui-widgets-enterAddressLine1"]
${AddressLine2}    //*[@id="address-ui-widgets-enterAddressLine2"]
${AddressCity}    //*[@id="address-ui-widgets-enterAddressCity"]
${AddressState}    //*[@id="address-ui-widgets-enterAddressStateOrRegion"]
${State}    //a[contains(text(),"state")]
${UseThisAddress}    //*[contains(text(),"Use this address")]/parent::span

${DeliveryName}    //*[@id="deliver-to-customer-text"]
${DeliveryAddress}    //*[@id="deliver-to-address-text"]

&{PRODUCT_WF-C510}    
...    name=Sony WF-C510 Wireless Bluetooth Earbuds with Mic, TWS, in Ear, Ambient Sound Mode, Small and Comfortable, IPX4, Quick Charge, Multipoint Connectivity, Customized EQ, Up to 22 Hours Battery- Black    
...    stock=In stock
...    price=4,226

&{AddressDetails}    
...    FullName=Captin Winter
...    PhoneNumber=1291112911  
...    PostalCode=110043 
...    AddressLine1=B-59  
...    AddressLine2=Gopal Nagar
...    AddressCity=Najafagrh
...    State=DELHI
   
${PriceListOfProducts}    //*[@data-component-type="s-search-result"][//span[contains(text(),"Name")]]//following-sibling::span[@class="a-price-whole"]
${ProductList}    //*[@data-component-type="s-search-result"]//span[contains(text(),"Name")]   

${SearchedProducts}    //div[@data-component-type="s-search-result"]/descendant::h2/span
${SearchedProductsSponsered}    //div[@data-component-type="s-search-result"]/descendant::h2


&{ProductAndPrices}
...    Sony WF-C510 Wireless Bluetooth Earbuds with Mic, TWS, in Ear, Ambient Sound Mode, Small and Comfortable, IPX4, Quick Charge, Multipoint Connectivity, Customized EQ, Up to 22 Hours Battery- Black=4,226
...    Sony WF-1000XM5 Active Noise Cancelling Wireless Bluetooth in Ear Earbuds with Mic, Up to 36 Hours Battery Life - Black=22,828
...    Nike Up Or Down Silver Deodorant for Men, 200ml=286
