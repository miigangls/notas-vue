/*=============================================
App de notas con Vue 1.0
=============================================*/

// Formatea la fecha como dd/mm/aaaa
Vue.filter('fecha', function(valor){

	if(!valor){
		return '';
	}

	var fecha = new Date(valor.replace(' ', 'T'));

	var dia = ('0' + fecha.getDate()).slice(-2);
	var mes = ('0' + (fecha.getMonth() + 1)).slice(-2);

	return dia + '/' + mes + '/' + fecha.getFullYear();

});

new Vue({

	el: '#app',

	data: {
		notas: [],
		nota: {
			id: null,
			titulo: '',
			contenido: ''
		},
		editando: false,
		busqueda: ''
	},

	ready: function(){
		this.cargar();
	},

	methods: {

		cargar: function(){

			var self = this;

			$.getJSON('api/notas.php', function(notas){
				self.notas = notas;
			});

		},

		guardar: function(){

			if($.trim(this.nota.titulo) === ''){
				return;
			}

			if(this.editando){
				this.actualizar();
			}else{
				this.crear();
			}

		},

		crear: function(){

			var self = this;

			$.ajax({
				url: 'api/notas.php',
				method: 'POST',
				contentType: 'application/json',
				data: JSON.stringify({
					titulo: this.nota.titulo,
					contenido: this.nota.contenido
				}),
				success: function(){
					self.cancelar();
					self.cargar();
				}
			});

		},

		editar: function(nota){

			this.nota = {
				id: nota.id,
				titulo: nota.titulo,
				contenido: nota.contenido
			};

			this.editando = true;

		},

		actualizar: function(){

			var self = this;

			$.ajax({
				url: 'api/notas.php',
				method: 'PUT',
				contentType: 'application/json',
				data: JSON.stringify(this.nota),
				success: function(){
					self.cancelar();
					self.cargar();
				}
			});

		},

		cancelar: function(){

			this.nota = {
				id: null,
				titulo: '',
				contenido: ''
			};

			this.editando = false;

		},

		eliminar: function(nota){

			if(!confirm('¿Borrar la nota "' + nota.titulo + '"?')){
				return;
			}

			var self = this;

			$.ajax({
				url: 'api/notas.php?id=' + nota.id,
				method: 'DELETE',
				success: function(){
					self.cargar();
				}
			});

		}

	}

});
