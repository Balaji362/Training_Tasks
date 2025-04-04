function findWords() {

    var input = document.getElementById("string").value.trim();
    var errorDiv = document.getElementById("error");
    var largeDiv = document.getElementById("large");
    var smallDiv = document.getElementById("small");

    errorDiv.innerHTML = "";
    largeDiv.innerHTML = "";
    smallDiv.innerHTML = "";


    if (input == "") {
        errorDiv.innerHTML = "Please enter sentence";
    }else if(/\d/.test(input)){
        errorDiv.innerHTML = "Numbers are not allowed";
    }else if (/[^a-zA-Z\s]/.test(input)) {
        errorDiv.innerHTML = "Special character(s) are not allowed";
    }else{
        var words = input.split(/\s+/).filter(word => word.length > 0);
        if (words.length < 2) {
            errorDiv.innerHTML = "Please enter a sentence which has more than one word";
        } else {
            var smallest = [words[0]], largest = [words[0]];
            var minlength=words[0].length, maxlength=words[0].length;
            for (var word of words) {
                if (word.length < minlength){
                    smallest = [word];
                    minlength=word.length
                } else if(word.length == minlength && !smallest.includes(word)){
                    smallest.push(word);
                }

                if (word.length > maxlength){
                    largest = [word];
                    maxlength=word.length
                } else if(word.length == maxlength && !largest.includes(word)){
                    largest.push(word);
                }
            }
                
                if (minlength == maxlength) {
                    errorDiv.innerHTML = "All words are equal in lenght";
                }else{
                    largeDiv.innerHTML="Largest:"+" "+largest;
                    smallDiv.innerHTML="Smallest:"+" "+smallest;
                }
            }
        }
    }