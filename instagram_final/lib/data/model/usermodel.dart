class Usermodel {
   String email;
   String username;
   String name;
   String profile;
   List<dynamic> followers;
   List<dynamic> following;
   
   Usermodel(
    this.email,
    this.username,
    this.name,
    this.profile,
    this.followers,
    this.following,
   );
}