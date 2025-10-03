package id.co.awan.jeestarted.model

import jakarta.persistence.Column
import jakarta.persistence.Entity
import jakarta.persistence.Id
import jakarta.persistence.Table

@Entity
@Table(name = "chain", schema = "walle")
class Chain {

    @Id
    @Column(name = "id")
    lateinit var id: String

    @Column(name = "name")
    lateinit var chainName: String;

    @Column(name = "token_symbol")
    lateinit var tokenSymbol: String;

    @Column(name = "token_name")
    lateinit var tokenName: String;
}