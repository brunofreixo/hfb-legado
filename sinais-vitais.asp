<div class="card card-success">
				<div class="card-header">
					<h3 class="card-title">Sinais vitais</h3>
					<div  id="sn" class="card-tools">
					  <button type="button" class="btn btn-tool" data-card-widget="collapse">
						<i class="fas fa-minus"></i>
					  </button>
					</div>
				</div>
				<!-- /.card-header -->
				<div class="card-body">
					<div class="col-md-12">
						<div class="row">
							<div class="col-md-2">
								<label>PA:</label>
								<%response.write rsquery("pa") & " mmHg"%> 
							</div>
							<div class="col-md-2">
								<label>FC:</label>
								<%response.write rsquery("fc") & " bpm"%>
							</div>
							<div class="col-md-2">
								<label>FR:</label>
								<%response.write rsquery("fr") & " mrpm"%>
							</div>
							<div class="col-md-1">
								<label>TAx:</label>
								<%response.write rsquery("tax") & " ºC"%>
							</div>
							<div class="col-md-2">
								<label>SaO2:</label>
								<%response.write rsquery("sato2") & " %"%>
							</div>
							<div class="col-md-2">
								<label>HGT:</label>
								<%response.write rsquery("hgt") & " mg/dL"%>
							</div>
							<div class="col-md-1">
								<label>DOR:</label>
								<%response.write rsquery("dor") & " dor"%>
							</div>
						</div>
						<!-- /.row -->
					</div>
					<!-- /.12 -->
				</div>
				<!-- /.card-body -->
			</div>