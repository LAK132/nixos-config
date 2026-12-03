{
	inputs = {
		codingway.url = ./codingway;
		halmarut.url = ./halmarut;
		kicodora.url = ./kicodora;
		matoya.url = ./matoya;
		minfilia.url = ./minfilia;
		mylla.url = ./mylla;
		ryne.url = ./ryne;
		yshtola.url = ./yshtola;
	};

	outputs = inputs: {
		nixosModules = {
			codingway.imports = [ inputs.codingway.nixosModule ];
			halmarut.imports = [ inputs.halmarut.nixosModule ];
			kicodora.imports = [ inputs.kicodora.nixosModule ];
			matoya.imports = [ inputs.matoya.nixosModule ];
			minfilia.imports = [ inputs.minfilia.nixosModule ];
			mylla.imports = [ inputs.mylla.nixosModule ];
			ryne.imports = [ inputs.ryne.nixosModule ];
			yshtola.imports = [ inputs.yshtola.nixosModule ];
		};
	};
}
