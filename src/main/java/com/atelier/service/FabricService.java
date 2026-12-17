package com.atelier.service;

import com.atelier.model.Fabric;
import java.util.List;

public class FabricService {

    public List<Fabric> getAllFabrics() {

        return List.of(

                new Fabric(
                        "Silk",
                        "An elegant fabric with a luxurious natural sheen.",
                        "Smooth and flowing",
                        "All seasons",
                        "Evening gowns, blouses, scarves",
                        "#D8B8A0"
                ),

                new Fabric(
                        "Satin",
                        "A glossy weave with a graceful drape.",
                        "Glossy and soft",
                        "All seasons",
                        "Dresses, skirts, evening wear",
                        "#801F3D"
                ),

                new Fabric(
                        "Velvet",
                        "A rich pile fabric associated with luxury.",
                        "Soft and plush",
                        "Autumn / Winter",
                        "Gowns, jackets, statement pieces",
                        "#641C34"
                ),

                new Fabric(
                        "Cotton",
                        "A versatile and breathable natural fabric.",
                        "Soft and lightweight",
                        "Spring / Summer",
                        "Shirts, casual dresses, everyday wear",
                        "#F0E4D2"
                ),

                new Fabric(
                        "Linen",
                        "A breathable fabric with a natural texture.",
                        "Textured and airy",
                        "Summer",
                        "Trousers, shirts, summer dresses",
                        "#C8B69C"
                ),

                new Fabric(
                        "Denim",
                        "A durable twill fabric used in casual fashion.",
                        "Structured and durable",
                        "All seasons",
                        "Jeans, jackets, skirts",
                        "#405D78"
                ),

                new Fabric(
                        "Chiffon",
                        "A lightweight, sheer fabric with delicate movement.",
                        "Sheer and flowing",
                        "Spring / Summer",
                        "Layered dresses, scarves, blouses",
                        "#D9B4BE"
                ),

                new Fabric(
                        "Organza",
                        "A sheer fabric that provides volume and structure.",
                        "Crisp and transparent",
                        "All seasons",
                        "Couture gowns, sleeves, overlays",
                        "#E8DCD3"
                ),

                new Fabric(
                        "Tweed",
                        "A textured woven fabric with a classic appearance.",
                        "Coarse and structured",
                        "Autumn / Winter",
                        "Blazers, skirts, coats",
                        "#8A7968"
                ),

                new Fabric(
                        "Lace",
                        "An ornamental openwork fabric.",
                        "Delicate and decorative",
                        "All seasons",
                        "Romantic dresses, trims, bridal wear",
                        "#F4EBDD"
                )
        );
    }
}