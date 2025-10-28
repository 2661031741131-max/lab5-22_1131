class Dog {
  final String breed;
  final String imageUrl;
  final int price;
  final String age;
  final String birthday;

  Dog({
    required this.breed,
    required this.imageUrl,
    required this.price,
    required this.age,
    required this.birthday,
  });
}

final List<Dog> dogList = [
  Dog(
      breed: 'ปอม',
      imageUrl:
          'https://scontent.fkdt3-1.fna.fbcdn.net/v/t39.30808-6/571119499_1162732145966591_4897007452057338074_n.jpg?stp=cp6_dst-jpg_tt6&_nc_cat=108&ccb=1-7&_nc_sid=833d8c&_nc_ohc=wofOG3PC0fcQ7kNvwHw_mn8&_nc_oc=AdmW5scu9otdH1kfpIedFObegkqQ8iScR1f_OGR1Fkd9RlC6GzdNAGlI3IWXxqcmB5A&_nc_zt=23&_nc_ht=scontent.fkdt3-1.fna&_nc_gid=IbTYNMCxsbQxcRmr_BizwQ&oh=00_AfcmhumkdpJssst5B2hlgUE7X5aStdqJJ0MgzOEInkaN_A&oe=69068708',
      price: 15000,
      age: '1 ปี',
      birthday: '01/01/2024'),
  Dog(
      breed: 'ชิสุ',
      imageUrl:
          'https://scontent.fkdt3-1.fna.fbcdn.net/v/t39.30808-6/552949352_122159331704762681_4308987791919893803_n.jpg?stp=cp6_dst-jpg_tt6&_nc_cat=101&ccb=1-7&_nc_sid=aa7b47&_nc_ohc=qm2rsYlh7RAQ7kNvwE49eHL&_nc_oc=Adn6e723a0lMTVJzMIKjrQVQWIz0fSTPuaKe2sdyR7-egznwMOflzGv7icMWeRC1v5Q&_nc_zt=23&_nc_ht=scontent.fkdt3-1.fna&_nc_gid=SwJIAq2DznX8w1vaPlZmAg&oh=00_AfedNp6fvROXmTXwSS0rXytACx0OgVMdxv2FDJw-RJNQ_g&oe=69069DEC',
      price: 12000,
      age: '2 ปี',
      birthday: '15/05/2023'),
  Dog(
      breed: 'โกลเด้น',
      imageUrl:
          'https://scontent.fkdt3-1.fna.fbcdn.net/v/t39.30808-6/571331765_845285108014422_7639682810069572845_n.jpg?_nc_cat=102&ccb=1-7&_nc_sid=aa7b47&_nc_ohc=9tMvuLp_ruUQ7kNvwGHFGJw&_nc_oc=AdlzRptra7zH-eVwgx2njTLvk7bf4TFxDvAlMHN01xSz4T0Kzy-nAfx11foxTalpYuU&_nc_zt=23&_nc_ht=scontent.fkdt3-1.fna&_nc_gid=DghWgLMSZUwoDORBzhKa-A&oh=00_Affyk9P5dyn3pB1nv8PaW2oSpT2iWAyAUKUWlYIBXpBlBw&oe=69068063',
      price: 20000,
      age: '1.5 ปี',
      birthday: '10/10/2023'),
  Dog(
      breed: 'บีเกิ้ล',
      imageUrl:
          'https://scontent.fkdt3-1.fna.fbcdn.net/v/t39.30808-6/571300930_32309995668647378_7610520045923333913_n.jpg?_nc_cat=103&ccb=1-7&_nc_sid=aa7b47&_nc_ohc=5rF0COP-L8kQ7kNvwF9B817&_nc_oc=AdngAS_JovVKCztIdM3wvaWlsZq-mZ-CUAORUs2WSN5UtyXdG4wV0EbBR1kbc53uXKs&_nc_zt=23&_nc_ht=scontent.fkdt3-1.fna&_nc_gid=ToiM62KTemQGQLq3PlzRJQ&oh=00_AfcHuQj3CCHKiCNnzhgT4GOQHH534ZaPQnFZu6yRHve2pA&oe=690690CF',
      price: 10000,
      age: '3 ปี',
      birthday: '20/07/2022'),
];
