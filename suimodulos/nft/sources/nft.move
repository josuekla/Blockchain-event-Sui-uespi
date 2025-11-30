module nft::badge_nft {
    
    use std::string::{Self, String};
    use sui::package::{Self, Publisher};
    use sui::display;
    use sui::kiosk_extension::disable;
    // use sui::coin_registry::description;
    // use sui_system::validator::image_url;
    // use sui::test_scenario::sender;

    public struct BADGE_NFT has drop{}

    public struct MeuNFT has key, store{
        id: UID,
        name: String, 
        description: String,
        image_url: String,
    }

    fun init(otw: BADGE_NFT, ctx: &mut TxContext){
        let publisher = package::claim(otw, ctx);
        transfer::public_transfer(publisher, tx_context::sender(ctx));


    }

    public entry fun mint(
        name : vector<u8>,
        description : vector<u8>,
        image_url : vector<u8>,
        ctx: &mut TxContext
    ){
        let meu_nft = MeuNFT {
            id: object::new(ctx),
            name: string::utf8(name),
            description: string::utf8(description),
            image_url: string::utf8(image_url),
        };
        transfer::public_transfer(meu_nft, tx_context::sender(ctx));
    }

     public entry fun create_display(
        publisher: &Publisher,
        ctx: &mut TxContext
    ) {
        let mut display = display::new_with_fields<MeuNFT>(
            publisher,
            vector[
                string::utf8(b"name"),
                string::utf8(b"description"),
                string::utf8(b"image_url")
            ],
            vector[
                string::utf8(b"{name}"),
                string::utf8(b"{description}"),
                string::utf8(b"{url}")
            ],
            ctx
        );

        display::update_version(&mut display);
        transfer::public_transfer(display, tx_context::sender(ctx));
    }

}