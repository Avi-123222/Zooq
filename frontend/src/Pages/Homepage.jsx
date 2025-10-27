import React from "react";
import HomeCarousel from "../customer/Components/Carousel/HomeCarousel";
import { homeCarouselData } from "../customer/Components/Carousel/HomeCaroselData";
import HomeProductSection from "../customer/Components/Home/HomeProductSection";
import { womenKurtas } from "../carouseldata/women/women_kurta";
import { womenDress } from "../carouseldata/women/women_dress";
import { womenGowns } from "../carouseldata/women/women_gowns";
import { womenSarees } from "../carouseldata/women/women_sarees";
import { WomenLehenga } from "../carouseldata/women/women_lehenga";
import { mensKurta } from "../carouseldata/men/mens_kurta";
import { menShirts } from "../carouseldata/men/mens_shirts";
import { menTshirts } from "../carouseldata/men/mens_tshirts";
import { menJeans } from "../carouseldata/men/mens_jeans";
import { mensShoes } from "../carouseldata/men/mens_shoes";

const Homepage = () => {
  return (
    <div className="">
      <HomeCarousel images={homeCarouselData} />

      <div className="space-y-10 py-20">
        <HomeProductSection data={womenKurtas} section={"Women's Kurtas"} url={'/women/clothings/women-kurtas'}/>
        <HomeProductSection data={womenDress} section={"Women's Dresses"} url={'/women/clothings/women-dresses'} />
        <HomeProductSection data={womenGowns} section={"Women's Gowns"} url={'/women/clothings/women-gouns'}/>
        <HomeProductSection data={womenSarees} section={"Women's Sarees"} url={'/women/clothings/women-sarees'}/>
        <HomeProductSection data={WomenLehenga} section={"Women's Lehenga"} url={'/women/clothings/women-lengha-choli'}/>
        <HomeProductSection data={mensKurta} section={"Men's Kurta"} url={'/men/clothings/men-kurtas'}/>
        <HomeProductSection data={menShirts} section={"Men's Shirts"} url={'/men/clothings/men-shirts'}/>
        <HomeProductSection data={menTshirts} section={"Men's T-Shirts"} url={'/men/clothings/men-tshirts'}/>
        <HomeProductSection data={menJeans} section={"Men's Jeans"} url={'/men/clothings/men-jeans'}/>
        <HomeProductSection data={mensShoes} section={"Men's Shoes"} url={'/'}/>
      </div>
    </div>
  );
};

export default Homepage;
