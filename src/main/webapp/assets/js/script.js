function searchService() {

    let service = document.getElementById("serviceSearch").value.trim();

    if (service === "") {

        alert("Please enter a service name.");

        return;
    }

    alert("You searched for: " + service);

}