modelos$sar <- ajusta_autorregressivo("SAR")
modelos$sar_box_cox <- ajusta_autorregressivo("SAR", lambda = lambda_box_cox)
