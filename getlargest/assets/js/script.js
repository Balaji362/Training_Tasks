function smallestLargest(event){
    event.preventDefault();

    var input=document.getElementById("getNumbers").value.trim();
    var errorDiv=document.getElementById("validateError");
    var resultDiv=document.getElementById("passResult");

    errorDiv.innerHTML="";
    resultDiv.innerHTML="";
    
    var userinput=input.replace(/\s/g,'');
    
    var numbers=userinput.split(',').filter(Boolean);

    if(userinput == ""){
        errorDiv.innerHTML = "Please enter a number";
    }else if(/[a-zA-Z]/.test(userinput)){
        errorDiv.innerHTML = "Letters are not allowed";
    }else if(/[^\d,]/.test(userinput)){
            errorDiv.innerHTML = "Special characters are not allowed";
    }else if(numbers.length != 2){
        errorDiv.innerHTML = "Please enter exactly two numbers";
    }else {
        var num1=numbers[0];
        var num2=numbers[1];
        if (num1 == num2){
            errorDiv.innerHTML = "Both the numbers are same"; 
        }else{
            var largest = num1 > num2 ? num1 : num2;
            resultDiv.innerHTML = "Largestnumber:"+" "+largest;
        }
    }
}
