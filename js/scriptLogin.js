

async function loginClient(){
    email    = document.getElementById("email").value;
    password = document.getElementById("mdp").value;

    const result = await fetch("https://127.0.0.1:8080/login", {
        method: "POST",
        body: {
            email, 
            password
        }
    })

    const body = await result.json() // body = {jwt: kpoQKEOQIJSRMP30Aaàçi}
    localStorage.setItem("jwt", body.jwt)


//     async function getData() {
//     try {
//         const response = await fetch("URL");

//         const data = await response.json();

//         console.log(data);

//     } catch (error) {
//         console.log(error);
//     }
// }

// getData();

}
