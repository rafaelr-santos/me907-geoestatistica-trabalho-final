modelos$car <- ajusta_autorregressivo("CAR")
modelos$car_box_cox <- ajusta_autorregressivo("CAR", lambda = lambda_box_cox)
