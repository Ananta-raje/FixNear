 min-height: 100vh; background: var(--background); color: var(--text);
font-family: Arial, Helvetica, sans-serif; } a { text-decoration: none;
} /* NAVBAR */ .navbar { background: white; border-bottom: 1px solid
var(--border); padding: 15px 0; } .nav-container { width: min(1160px,
92%); margin: auto; display: flex; justify-content: space-between;
align-items: center; gap: 15px; } .brand { display: flex; align-items:
center; gap: 10px; color: var(--navy); font-size: 24px; font-weight:
800; } .brand-icon { width: 40px; height: 40px; display: grid;
place-items: center; border-radius: 11px; background: var(--primary);
color: white; font-size: 21px; } .nav-actions { display: flex;
align-items: center; gap: 10px; } .nav-link { padding: 10px 15px;
border: 1px solid var(--border); border-radius: 9px; color: var(--text);
font-size: 12px; font-weight: 700; transition: 0.2s; } .nav-link:hover {
color: var(--primary); border-color: var(--primary); background:
#eef2ff; } .logout-link { background: #fff; color: #dc2626;
border-color: #fecaca; } .logout-link:hover { color: #b91c1c;
border-color: #dc2626; background: #fef2f2; } /* MAIN CONTAINER */

.container { width: min(1050px, 92%); margin: 40px auto 60px; } /* PAGE
HEADER */ .page-header { display: flex; justify-content: space-between;
align-items: center; gap: 20px; margin-bottom: 28px; } .eyebrow { color:
var(--primary); font-size: 11px; font-weight: 800; letter-spacing:
1.2px; margin-bottom: 9px; } .page-header h1 { color: var(--dark);
font-size: 29px; margin-bottom: 9px; } .page-header p { color:
var(--muted); font-size: 13px; line-height: 1.7; } .find-button {
display: inline-flex; justify-content: center; align-items: center; gap:
8px; padding: 12px 17px; border: 1px solid var(--primary);
border-radius: 9px; background: var(--primary); color: white; font-size:
12px; font-weight: 800; white-space: nowrap; transition: 0.2s; }

.find-button:hover { background: var(--primary-dark); color: white; } /*
SUCCESS MESSAGE */ .success-message { display: flex; align-items:
flex-start; gap: 13px; padding: 17px 19px; margin-bottom: 25px; border:
1px solid #bbf7d0; border-radius: 11px; background: #f0fdf4; color:
#166534; } .success-icon { font-size: 20px; font-weight: 800; }

.success-message strong { display: block; font-size: 13px;
margin-bottom: 5px; } .success-message p { font-size: 12px; line-height:
1.6; } /* BOOKING CARD */ .booking-card { margin-bottom: 20px; padding:
24px; background: white; border: 1px solid var(--border); border-radius:
15px; box-shadow: var(--shadow); transition: 0.2s; } .booking-card:hover
{ border-color: #c7d2fe; box-shadow: 0 12px 28px rgba(15, 23, 42, 0.07);
} .booking-header { display: flex; justify-content: space-between;
align-items: center; flex-wrap: wrap; gap: 12px; padding-bottom: 18px;
border-bottom: 1px solid var(--border); margin-bottom: 20px; }

.booking-id { color: var(--dark); font-size: 16px; font-weight: 800; }

.booking-id span { color: var(--muted); font-size: 12px; font-weight:
500; } /* STATUS BADGES */ .status { display: inline-flex; align-items:
center; gap: 6px; padding: 7px 13px; border-radius: 20px; font-size:
11px; font-weight: 800; } .PENDING { background: #fef3c7; color:
#92400e; } .ACCEPTED { background: #dbeafe; color: #1d4ed8; } .REJECTED
{ background: #fee2e2; color: #b91c1c; } .IN_PROGRESS { background:
#cffafe; color: #0e7490; } .COMPLETED { background: #dcfce7; color:
#15803d; } .CANCELLED { background: #f1f5f9; color: #475569; } /*
BOOKING DETAILS */ .booking-service { margin-bottom: 19px; }

.detail-label { color: var(--muted); font-size: 10px; font-weight: 800;
letter-spacing: 0.8px; margin-bottom: 7px; } .service-name { color:
var(--navy); font-size: 17px; font-weight: 800; line-height: 1.5;
overflow-wrap: anywhere; } .details-grid { display: grid;
grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 18px; padding:
19px 0; border-top: 1px solid var(--border); border-bottom: 1px solid
var(--border); } .detail-item { min-width: 0; } .detail-value { color:
var(--text); font-size: 13px; line-height: 1.7; overflow-wrap: anywhere;
} .detail-icon { margin-right: 6px; color: var(--primary); } /* AMOUNT
AND NOTES */ .booking-bottom { display: flex; justify-content:
space-between; align-items: flex-start; gap: 20px; padding-top: 18px; }

.amount-label { color: var(--muted); font-size: 11px; font-weight: 700;
margin-bottom: 6px; } .amount-value { color: var(--green); font-size:
21px; font-weight: 800; } .notes { max-width: 60%; } .notes
.detail-value { color: var(--muted); font-size: 12px; } /* EMPTY STATE
*/ .empty-state { padding: 65px 20px; text-align: center; background:
white; border: 1px dashed #cbd5e1; border-radius: 16px; } .empty-icon {
font-size: 43px; margin-bottom: 17px; } .empty-state h2 { color:
var(--dark); font-size: 20px; margin-bottom: 10px; } .empty-state p {
color: var(--muted); font-size: 13px; line-height: 1.7; margin-bottom:
22px; } /* FOOTER */ .footer { background: white; border-top: 1px solid
var(--border); padding: 22px 0; } .footer-content { width: min(1160px,
92%); margin: auto; display: flex; justify-content: space-between; gap:
12px; color: var(--muted); font-size: 12px; } /* RESPONSIVE */ @media
(max-width: 650px) { .nav-container { flex-wrap: wrap; } .brand {
font-size: 21px; } .brand-icon { width: 36px; height: 36px; } .nav-link
{ padding: 9px 11px; font-size: 11px; } .container { margin-top: 27px; }

.page-header { align-items: flex-start; flex-direction: column; }

.page-header h1 { font-size: 25px; } .find-button { width: 100%; }

.booking-card { padding: 18px; } .details-grid { grid-template-columns:
1fr; gap: 15px; } .booking-bottom { flex-direction: column; } .notes {
max-width: 100%; } .footer-content { flex-direction: column; text-align:
center; } }
</style>

</head>

<body>

	<!-- NAVBAR -->

	<header class="navbar">

		<div class="nav-container">

			<a href="${pageContext.request.contextPath}/customer-dashboard.jsp"
				class="brand"> <span class="brand-icon">&#9733;</span> FixNear

			</a>

			<div class="nav-actions">

				<a href="${pageContext.request.contextPath}/services"
					class="nav-link"> Find Services </a> <a
					href="${pageContext.request.contextPath}/logout"
					class="nav-link logout-link"> Logout </a>

			</div>

		</div>

	</header>

	<!-- MAIN CONTENT -->

	<main class="container">

		<!-- PAGE HEADER -->

		<section class="page-header">

			<div>

				<div class="eyebrow">CUSTOMER ACCOUNT</div>

				<h1>My Bookings</h1>

				<p>Track your service requests and check the latest status of
					your bookings.</p>

			</div>

			<a href="${pageContext.request.contextPath}/services"
				class="find-button"> + Find Services </a>

		</section>

		<!-- BOOKING SUCCESS MESSAGE -->

		<c:if test="${param.success == 'created'}">

			<div class="success-message">

				<span class="success-icon">&#10003;</span>

				<div>

					<strong>Booking Created Successfully!</strong>

					<p>
						Your booking request has been submitted. Booking ID: <strong>
							<c:out value="${param.bookingId}" />
						</strong>
					</p>

				</div>

			</div>

		</c:if>

		<!-- BOOKING LIST -->

		<c:choose>

			<c:when test="${empty bookings}">

				<!-- EMPTY STATE -->

				<div class="empty-state">

					<div class="empty-icon">&#128203;</div>

					<h2>No Bookings Yet</h2>

					<p>You haven't booked any services yet. Explore available
						professionals and book your first service today.</p>

					<a href="${pageContext.request.contextPath}/services"
						class="find-button"> Explore Services </a>

				</div>

			</c:when>

			<c:otherwise>

				<c:forEach var="booking" items="${bookings}">

					<article class="booking-card">

						<!-- BOOKING HEADER -->

						<div class="booking-header">

							<div class="booking-id">

								Booking #
								<c:out value="${booking.bookingId}" />

							</div>

							<span class="status ${booking.bookingStatus}"> <c:out
									value="${booking.bookingStatus}" />

							</span>

						</div>

						<!-- SERVICE NAME -->

						<div class="booking-service">

							<div class="detail-label">SERVICE BOOKED</div>

							<h2 class="service-name">

								<c:out value="${booking.serviceDescription}" />

							</h2>

						</div>

						<!-- BOOKING INFORMATION -->

						<div class="details-grid">

							<div class="detail-item">

								<div class="detail-label">BOOKING DATE</div>

								<p class="detail-value">

									<span class="detail-icon">&#128197;</span>

									<c:out value="${booking.bookingDate}" />

								</p>

							</div>

							<div class="detail-item">

								<div class="detail-label">BOOKING TIME</div>

								<p class="detail-value">

									<span class="detail-icon">&#128336;</span>

									<c:out value="${booking.bookingTime}" />

								</p>

							</div>

							<div class="detail-item">

								<div class="detail-label">SERVICE ADDRESS</div>

								<p class="detail-value">

									<span class="detail-icon">&#128205;</span>

									<c:out value="${booking.serviceAddress}" />

								</p>

							</div>

							<div class="detail-item">

								<div class="detail-label">BOOKING STATUS</div>

								<p class="detail-value">

									<c:out value="${booking.bookingStatus}" />

								</p>

							</div>

						</div>

						<!-- AMOUNT AND NOTES -->

						<div class="booking-bottom">

							<div>

								<div class="amount-label">TOTAL AMOUNT</div>

								<div class="amount-value">

									&#8377;
									<c:out value="${booking.totalAmount}" />

								</div>

							</div>

							<div class="notes">

								<div class="amount-label">ADDITIONAL NOTES</div>

								<p class="detail-value">

									<c:out value="${booking.customerNotes}"
										default="No additional notes" />

								</p>

							</div>

						</div>

					</article>

				</c:forEach>

			</c:otherwise>

		</c:choose>

	</main>

	<!-- FOOTER -->

	<footer class="footer">

		<div class="footer-content">

			<span>&copy; 2026 FixNear. All rights reserved.</span> <span>Connecting
				you with trusted local professionals.</span>

		</div>

	</footer>

</body>
</html>