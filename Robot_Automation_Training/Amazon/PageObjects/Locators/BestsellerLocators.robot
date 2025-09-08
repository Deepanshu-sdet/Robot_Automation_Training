*** Variables ***
${BestSellingCategory}    //div[@aria-roledescription="carousel"]/descendant::h2
${BestSellingProductName}    //h2[text()="Category"]/parent::div/parent::div/parent::div//div[contains(@class,"p13n-sc-truncate-desktop-type2")]
${BestSellingProductRating}    //h2[text()="Category"]/parent::div/parent::div/parent::div//i[contains(@class,"a-icon a-icon-star-small")]/span
${BestSellingProductPrice}    //h2[text()="Category"]/parent::div/parent::div/parent::div//span[contains(@class,"a-color-price")]/span