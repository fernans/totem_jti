package  {
	
	import flash.display.MovieClip;
	import flash.events.MouseEvent;
	import flash.events.Event;
	import flash.events.IOErrorEvent;
	import flash.display.Loader;
	import flash.net.URLRequest;
	import flash.display.LoaderInfo;
	import flash.display.Bitmap;
	
	
	public class Seccion extends MovieClip {
		
		public var base:Loader=new Loader();
		public var over:Loader=new Loader();
		public var texto:Loader=new Loader();
		public var foto:Loader=new Loader();
		
		public const E_OFF:Number=0;
		public const E_OVER:Number=1;
		public const E_OPEN:Number=2;
		public var estado:Number=E_OFF;
		
		public function Seccion() {
			// constructor code
			this.addChild(base);base.visible=true;
			this.addChild(over);over.visible=false;
			//this.addChild(texto);texto.visible=false;
			//this.addChild(foto);foto.visible=false;
			//base.name="base"; over.name="over"; texto.name="texto"; foto.name="foto";
			base.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, error);
			over.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, error);
			texto.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, error);
			foto.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, error);
			base.contentLoaderInfo.addEventListener(Event.COMPLETE, allowSmooth);
			over.contentLoaderInfo.addEventListener(Event.COMPLETE, allowSmooth);
			texto.contentLoaderInfo.addEventListener(Event.COMPLETE, allowSmooth);
			foto.contentLoaderInfo.addEventListener(Event.COMPLETE, allowSmooth);
			
			addEventListener(MouseEvent.CLICK, pulsar);
		}
		
		public function allowSmooth(e:Event=null) {
			var li:LoaderInfo=(e.target as LoaderInfo);
			if (li!=null) {
				var b:Bitmap=(li.content as Bitmap);
				if (b!=null) b.smoothing=true;
			}
		}
		
		public function setParameters(_base:String=null, _over:String=null, _foto:String=null, _texto:String=null) {
			if (_base!=null) base.load(new URLRequest(_base));
			if (_over!=null) over.load(new URLRequest(_over));
			if (_foto!=null) foto.load(new URLRequest(_foto));
			if (_texto!=null) texto.load(new URLRequest(_texto));
		}
		
		public function error(e:IOErrorEvent=null) {
			var li:LoaderInfo=(e.target as LoaderInfo);
			trace("IOError: "+li.loader.name+" > "+li.url);
		}
		
		public function pulsar(e:Event=null) {
			var p:Jti=(root as Jti);
			if (this.estado==this.E_OFF) {
				// apagar resto de secciones
				p.seleccionar(this);
			} else if (this.estado==this.E_OVER) {
				// lanzar seccion
				p.lanzarSeccion(this);
				this.estado=this.E_OPEN;
			}
		}
		
		public function activate(active:Boolean=false) {
			if (active) {
				base.visible=texto.visible=foto.visible=false;
				over.visible=true;
				this.estado=this.E_OVER;
			} else {
				over.visible=texto.visible=foto.visible=false;
				base.visible=true;
				this.estado=this.E_OFF;
			}
		}
		
		public function isSeleccted():Boolean {
			return (this.estado!=this.E_OFF);
		}
		
	}
	
}
