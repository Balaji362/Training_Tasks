function formValidation(event){
    event.preventDefault();

    var firstname = document.getElementById("firstname").value.trim();
    var lastname = document.getElementById("lastname").value.trim();
    var email = document.getElementById("email").value.trim();
    var phone = document.getElementById("phone").value.trim();
    var zipcode = document.getElementById("zipcode").value.trim();
    var address = document.getElementById("address").value.trim();
    var firsterror= document.getElementById("firstError");
    var lasterror= document.getElementById("lastError");
    var emailerror= document.getElementById("emailError");
    var phoneerror= document.getElementById("phoneError");
    var ziperror= document.getElementById("zipError");
    var addresserror= document.getElementById("addressError");

    firsterror.innerHTML="";
    lasterror.innerHTML="";
    emailerror.innerHTML="";
    phoneerror.innerHTML="";
    ziperror.innerHTML="";
    addresserror.innerHTML="";
    
    var valid=true;

    if(/[^a-zA-Z]/.test(firstname)){
    firsterror.innerHTML = "Please enter a valid name*";
    valid = false; 
}
    if(firstname == ""){
    firsterror.innerHTML = "Please enter the firstname*";
    valid = false;
}
    if(/[^a-zA-Z]/.test(lastname)){
    lasterror.innerHTML = "Please enter the valid name*";
    valid = false;
}
    if(lastname == ""){
    lasterror.innerHTML = "Please enter the lastname*";
    valid = false;
 
}
    if(email == "" || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)){
    emailerror.innerHTML = "Please enter valid email*";
    valid = false;

}
    if(phone == "" || !/^\d{10}$/.test(phone)){
    phoneerror.innerHTML = "Please enter a valid 10-digit phone number*";
    valid = false;

}
    if(zipcode.length!=6){
    ziperror.innerHTML = "Please enter a valid 6-digit zipcode*";
    valid = false;

}
    if(address == ""){
    addresserror.innerHTML = "Please enter a address";
    valid = false;
}
}

