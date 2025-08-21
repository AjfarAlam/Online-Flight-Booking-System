<?php
include_once 'helpers/helper.php';
subview('header.php');

if(isset($_SESSION['userId'])) {
    require 'helpers/init_conn_db.php';
    ?>

    <style>
        body {
            background: #bdc3c7;  /* fallback for old browsers */
            background: -webkit-linear-gradient(to right, #2c3e50, #bdc3c7);  /* Chrome 10-25, Safari 5.1-6 */
            background: linear-gradient(to right, #2c3e50, #bdc3c7); /* W3C, IE 10+/ Edge, Firefox 16+, Chrome 26+, Opera 12+, Safari 7+ */

        }
        @font-face {
            font-family: 'product sans';
            src: url('assets/css/Product Sans Bold.ttf');
        }
        div.out {
            padding: 30px;
            box-shadow: 0 4px 8px 0 rgba(0, 0, 0, 0.2), 0 6px 20px 0 rgba(0, 0, 0, 0.19);
            border-top-left-radius: 20px;
            border-bottom-right-radius: 20px;
        }
        .city {
            font-size: 24px;
        }
        p {
            margin-bottom: 10px;
            font-family: product sans;
        }
        .alert {
            /* font-family: 'Courier New', Courier, monospace; */
            font-weight: bold;
        }
        .date {
            font-size: 24px;
        }
        .time {
            font-size: 27px;
            margin-bottom: 0px;
        }
        .stat {
            font-size: 17px;
        }
        h1 {
            font-weight: lighter !important;
            font-size: 45px !important;
            margin-bottom: 20px;
            font-family :'product sans' !important;
            font-weight: bolder;
        }
        .row {
            background-color: white;
        }
        @font-face {
            font-family: 'product sans';
            src: url('assets/css/Product Sans Bold.ttf');
        }

    </style>

    <main>
        <div class="container">
            <h1 class="text-center text-light mt-4 mb-4">FLIGHT STATUS</h1>
            <div class="out">
                <table class="table table-bordered table-hover">
                    <thead class="bg-light">
                    <tr>
                        <th>Booking ID</th>
                        <th>User Name</th>
                        <th>Flight ID</th>
                        <th>Type</th>
                        <th>Passengers</th>
                        <th>Price</th>
                        <th>Return Date</th>
                        <th>Class</th>
                    </tr>
                    </thead>
                    <tbody>
                    <?php
                    $sql = 'SELECT b.booking_id, u.username, b.flight_id, b.type, b.passengers, b.price, b.return_date, b.class
                            FROM bookings AS b
                            JOIN users AS u ON b.user_id = u.user_id
                            WHERE b.user_id = ?';

                    $stmt = mysqli_stmt_init($conn);
                    if (mysqli_stmt_prepare($stmt, $sql)) {
                        $user_id = $_SESSION['userId'];
                        mysqli_stmt_bind_param($stmt, 'i', $user_id);
                        mysqli_stmt_execute($stmt);
                        $result = mysqli_stmt_get_result($stmt);

                        while ($row = mysqli_fetch_assoc($result)) {
                            echo '<tr>';
                            echo '<td>' . $row['booking_id'] . '</td>';
                            echo '<td>' . $row['username'] . '</td>';
                            echo '<td>' . $row['flight_id'] . '</td>';
                            echo '<td>' . $row['type'] . '</td>';
                            echo '<td>' . $row['passengers'] . '</td>';
                            echo '<td>' . $row['price'] . '</td>';
                            echo '<td>' . $row['return_date'] . '</td>';
                            echo '<td>' . $row['class'] . '</td>';
                            echo '</tr>';
                        }

                        mysqli_stmt_close($stmt);
                    } else {
                        // Handle database query error
                        echo "Error: " . mysqli_error($conn);
                    }
                    ?>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

    <?php
}
subview('footer.php');
?>




