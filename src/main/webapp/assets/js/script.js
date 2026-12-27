function searchService() {

	let service = document.getElementById("serviceSearch").value.trim();

	console.log("Search function called:", service);

	if (service === "") {
		alert("Please enter a service name.");
		return;
	}

	window.location.href =
		window.location.origin +
		window.location.pathname.substring(0, window.location.pathname.lastIndexOf("/")) +
		"/services?search=" + encodeURIComponent(service);
}