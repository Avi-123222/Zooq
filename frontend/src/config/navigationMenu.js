export const navigation = {
    categories: [
      {
        id: 'women',
        name: 'Women',
        featured: [
          {
            name: 'New Arrivals',
            href: '/women/clothings/women-kurtas',
            imageSrc: 'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/n/u/l/3xl-sk-21-indigo-blue-kurta-kjfab-original-imah7tj9xfx2fxxx.jpeg?q=70',
            imageAlt: 'Models sitting back to back, wearing Basic Tee in black and bone.',
          },
          {
            name: 'New Arrivals',
            href: '/women/clothings/women-kurtas',
            imageSrc: 'https://rukminim2.flixcart.com/image/612/612/xif0q/gown/h/z/8/na-4xl-full-sleeve-stitched-new-dhamaka-miss-17-miss-clothing-na-original-imahybz9cep78pza.jpeg?q=70',
            imageAlt: 'Close up of Basic Tee fall bundle with off-white, ochre, olive, and black tees.',
          },
        ],
        sections: [
          {
            id: 'clothings',
            name: 'Clothings',
            items: [
              { name: 'Kurtas', id: 'women-kurtas' },
              { name: 'Dresses', id:"women-dresses", href: '#' },
              { name: 'Gouns', id: 'women-gouns' },
              { name: 'Sarees', id: 'women-sarees' },
              { name: 'Lengha Choli', id: 'women-lengha-choli' },
              { name: 'Tops', id:"women-tops" },
              { name: 'Women Jeans', id: 'women-jeans' },
            ],
          },
          {
            id: 'accessories',
            name: 'Accessories',
            items: [
              { name: 'Watches', id: 'women-watches' },
              { name: 'Wallets', id: 'women-wallets' },
              { name: 'Sunglasses', id: 'women-sunglasses' },
            ],
          },
          {
            id: 'brands',
            name: 'Brands',
            items: [
              { name: 'H&M', id: '#' },
              { name: 'LEVIS', id: '#' },
              { name: 'ZARA', id: '#' },
              { name: 'Biba', id: '#' },
              { name: 'Fabinida', id: '#' },
            ],
          },
        ],
      },
      {
        id: 'men',
        name: 'Men',
        featured: [
          {
            name: 'New Arrivals',
            id: '#',
            imageSrc: 'https://rukminim2.flixcart.com/image/612/612/xif0q/t-shirt/i/z/w/xl-holiday-sti-original-imah6zvzpzkgysx9.jpeg?q=70',
            imageAlt: 'Drawstring top with elastic loop closure and textured interior padding.',
          },
          {
            name: 'Artwork Tees',
            href: '/men/clothings/men-jeans',
            imageSrc: 'https://rukminim2.flixcart.com/image/612/612/xif0q/trouser/e/a/v/36-pic-pt190e051-indiclub-original-imagtyu5zekmdkvy.jpeg?q=70',
            imageAlt:
              'Three shirts in gray, white, and blue arranged on table with same line drawing of hands and shapes overlapping on front of shirt.',
          },
        ],
        sections: [
          {
            id: 'clothings',
            name: 'Clothing',
            items: [
              { name: 'Kurtas', id: 'men-kurtas' },
              { name: 'Shirts', id: 'men-shirts' },
              { name: 'T-Shirts', id: 'men-tshirts' },
              { name: 'Men Jeans', id: 'men-jeans' },
              { name: 'Sweaters', id: 'men-sweaters' },
              { name: 'Jackets', id: 'men-jackets' },
              { name: 'Activewear', id: 'men-activewears' },
              
            ],
          },
          {
            id: 'accessories',
            name: 'Accessories',
            items: [
              { name: 'Watches', id: 'men-watches' },
              { name: 'Wallets', id: 'men-wallets' },
              { name: 'Bags', id: 'men-bags' },
              { name: 'Sunglasses', id: 'men-sunglasses' },
              { name: 'Hats', id: 'men-hats' },
              { name: 'Belts', id: 'men-belts' },
            ],
          },
          {
            id: 'brands',
            name: 'Brands',
            items: [
              { name: 'Allen Solly', id: '#' },
              { name: 'Peter England', id: '#' },
              { name: 'Louis Philippe', id: '#' },
              { name: 'U.S. POLO ASSN', id: '#' },
            ],
          },
        ],
      },

      // kids section
      {
        id: 'kids',
        name: 'Kids',
        featured: [
          {
            name: 'New Arrivals',
            id: '#',
            imageSrc: 'https://rukminim2.flixcart.com/image/612/612/xif0q/kids-t-shirt/u/o/0/8-9-years-na-kd-708-because-red-s-atlans-clothes-original-imagz7bgp3hkzh7h.jpeg?q=70',
            imageAlt: 'Drawstring top with elastic loop closure and textured interior padding.',
          },
          {
            name: 'New Arrivals',
            id: '#',
            imageSrc: 'https://rukminim2.flixcart.com/image/612/612/xif0q/kids-dress/w/e/n/12-18-months-stripe-pink-top-bag-mt-sahin-dresses-original-imah853r7gvyeayz.jpeg?q=70',
            imageAlt:
              'Three shirts in gray, white, and blue arranged on table with same line drawing of hands and shapes overlapping on front of shirt.',
          },
        ],
        sections: [
          {
            id: 'clothing',
            name: 'Clothing',
            items: [
              { name: "Boys T-Shirts", id: 'dress' },
              { name: "Boys Ethnic Wear", id: 'shirt' },
              { name: "Boys Shorts", id: 'men-jeans' },
              { name: "Girls Dressess", id: '#' },
              { name: 'Girls Ethnic Wear', id: 't-shirt' },
              { name: 'Baby Boys Combo Sets', id: '#' },
              { name: 'Baby Girls Combo Sets', id: '#' },
              
            ],
          },
          {
            id: 'accessories',
            name: 'Accessories',
            items: [
              { name: 'Kids Watches', id: '#' },
              { name: 'Kids Sunglassess', id: '#' },
              { name: 'Kids Bags', id: '#' },
            ],
          },
          {
            id: 'brands',
            name: 'Brands',
            items: [
              { name: 'Re-Arranged', id: '#' },
              { name: 'Counterfeit', id: '#' },
              { name: 'Full Nelson', id: '#' },
              { name: 'My Way', id: '#' },
            ],
          },
        ],
      },
    ],
  }