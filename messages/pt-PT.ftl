no-links =
    .text = SEM ENLACES
    .tts = Sem enlaces
    .morse = SEM ENLACES

incoming-text =
    .text = { $source } diz: { $body }
    .tts = { $kind ->
        [node] O nó { $source } diz: { $body }
       *[callsign] { $source } diz: { $body }
        }
    .morse = { $source } DIZ { $body }

peer-connected-local =
    .text = { $peer } ligou-se
    .tts = { $peer } ligou-se
    .morse = { $peer } CONECTADO

peer-disconnected-local =
    .text = { $peer } desligou-se
    .tts = { $peer } desligou-se
    .morse = { $peer } DESCONECTADO

link-status =
    .text = { $count ->
        [1] ENLACE { $peer } { $mode ->
            [transceive] TRANSMISSÃO E RECEÇÃO
            [monitor] ESCUTA
           *[local] LOCAL
        }
       *[other] { $count } ENLACES { $peer } { $mode ->
            [transceive] TRANSMISSÃO E RECEÇÃO
            [monitor] ESCUTA
           *[local] LOCAL
        }
    }
    .tts = { $count ->
        [1] Enlace { $peer } { $mode ->
            [transceive] transmissão e receção
            [monitor] escuta
           *[local] local
        }
       *[other] { $count } enlaces { $peer } { $mode ->
            [transceive] transmissão e receção
            [monitor] escuta
           *[local] local
        }
    }
    .morse = { $count ->
        [1] ENLACE { $peer } { $mode ->
            [transceive] TX RX
            [monitor] ESCUTA
           *[local] LOCAL
        }
       *[other] { $count } ENLACES { $peer } { $mode ->
            [transceive] TX RX
            [monitor] ESCUTA
           *[local] LOCAL
        }
    }

last-keyed-none =
    .text = SEM TRANSMISSÃO ANTERIOR
    .tts = Nenhuma estação transmitiu até agora
    .morse = SEM TX RECENTE

last-keyed =
    .text = ÚLTIMA TRANSMISSÃO: { $peer }
    .tts = Último nó a transmitir: { $peer }
    .morse = ULTIMA TX { $peer }

peer-connected-third-party =
    .text = { $first } LIGOU-SE A { $second }
    .tts = { $first } ligou-se a { $second }
    .morse = { $first } CONECTADO A { $second }

peer-disconnected-third-party =
    .text = { $first } DESLIGOU-SE DE { $second }
    .tts = { $first } desligou-se de { $second }
    .morse = { $first } DESCONECTADO DE { $second }

day-of-week =
    .text = { $day ->
        [sunday] domingo
        [monday] segunda-feira
        [tuesday] terça-feira
        [wednesday] quarta-feira
        [thursday] quinta-feira
        [friday] sexta-feira
        *[saturday] sábado
    }
    .tts = { $day ->
        [sunday] domingo
        [monday] segunda-feira
        [tuesday] terça-feira
        [wednesday] quarta-feira
        [thursday] quinta-feira
        [friday] sexta-feira
        *[saturday] sábado
    }
    .morse = { $day ->
        [sunday] DOMINGO
        [monday] SEGUNDA
        [tuesday] TERCA
        [wednesday] QUARTA
        [thursday] QUINTA
        [friday] SEXTA
        *[saturday] SABADO
    }

greeting-morning =
    .text = Bom dia
    .tts = Bom dia
    .morse = BOM DIA

greeting-afternoon =
    .text = Boa tarde
    .tts = Boa tarde
    .morse = BOA TARDE

greeting-evening =
    .text = Boa noite
    .tts = Boa noite
    .morse = BOA NOITE

time-announcement =
    .text = { $greeting_text }. Hora: { $time }.
    .tts = { $greeting_tts }. Hora: { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $hour ->
        [doze] { $period ->
            [am] meia-noite
           *[pm] meio-dia
        }
        [um] uma{ $join }hora
        [dois] duas{ $join }horas
       *[other] { $hour }{ $join }horas
    }{ $join }{ $exact_hour ->
        [yes] em ponto
       *[no] e{ $join }{ $minute }{ $include_seconds ->
            [yes] { $join }e{ $join }{ $second_number ->
                [1] um{ $join }segundo
               *[other] { $second }{ $join }segundos
            }
           *[no] { "" }
        }
    }{ $hour ->
        [doze] { "" }
       *[other] { $join }{ $period ->
            [am] da manhã
           *[pm] { $hour ->
                [sete] da noite
                [oito] da noite
                [nove] da noite
                [dez] da noite
                [onze] da noite
               *[other] da tarde
            }
        }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $hour }{ $join }{ $exact_hour ->
        [yes] em{ $join }ponto
       *[no] e{ $join }{ $minute }{ $include_seconds ->
            [yes] { $join }e{ $join }{ $second_number ->
                [1] um{ $join }segundo
               *[other] { $second }{ $join }segundos
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = zero{ $join }{ $number ->
        [0] zero
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] zero
        [1] um
        [2] dois
        [3] três
        [4] quatro
        [5] cinco
        [6] seis
        [7] sete
        [8] oito
        [9] nove
        [10] dez
        [11] onze
        [12] doze
        [13] treze
        [14] catorze
        [15] quinze
        [16] dezasseis
        [17] dezassete
        [18] dezoito
        [19] dezanove
        [20] vinte
        [21] vinte e um
        [22] vinte e dois
        [23] vinte e três
        [24] vinte e quatro
        [25] vinte e cinco
        [26] vinte e seis
        [27] vinte e sete
        [28] vinte e oito
        [29] vinte e nove
        [30] trinta
        [31] trinta e um
        [32] trinta e dois
        [33] trinta e três
        [34] trinta e quatro
        [35] trinta e cinco
        [36] trinta e seis
        [37] trinta e sete
        [38] trinta e oito
        [39] trinta e nove
        [40] quarenta
        [41] quarenta e um
        [42] quarenta e dois
        [43] quarenta e três
        [44] quarenta e quatro
        [45] quarenta e cinco
        [46] quarenta e seis
        [47] quarenta e sete
        [48] quarenta e oito
        [49] quarenta e nove
        [50] cinquenta
        [51] cinquenta e um
        [52] cinquenta e dois
        [53] cinquenta e três
        [54] cinquenta e quatro
        [55] cinquenta e cinco
        [56] cinquenta e seis
        [57] cinquenta e sete
        [58] cinquenta e oito
        [59] cinquenta e nove
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = nó,{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Hora: { $time }.
    .morse = { $time }

site-temperature =
    .text = Temperatura: { $temperature }
    .tts = A temperatura é de { $temperature }.
    .morse = TEMP { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label }: indisponível
    .tts = { $label } está indisponível.
    .morse = { $label } INDISP

site-query-unavailable =
    .text = Leitura solicitada indisponível
    .tts = A leitura solicitada da estação está indisponível.
    .morse = LEITURA INDISP

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label }: { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label }: ativo
    .tts = { $label }: ativo.
    .morse = { $label } ATIVO

site-input-inactive =
    .text = { $label }: inativo
    .tts = { $label }: inativo.
    .morse = { $label } INATIVO

site-unit-volts =
    .text = volts
    .tts = volts
    .morse = V

site-unit-amps =
    .text = ampères
    .tts = ampères
    .morse = A

site-unit-celsius =
    .text = graus Celsius
    .tts = graus Celsius
    .morse = C

site-unit-watts =
    .text = watts
    .tts = watts
    .morse = W

site-unit-joules =
    .text = joules
    .tts = joules
    .morse = J

site-unit-rpm =
    .text = RPM
    .tts = rotações por minuto
    .morse = RPM

site-unit-percent =
    .text = por cento
    .tts = por cento
    .morse = POR CENTO

loop-rejected =
    .text = ENLACE AO NÓ { $node } RECUSADO: CAUSARIA UM LAÇO
    .tts = Ligação a { $node } recusada para evitar um laço de enlaces
    .morse = ENLACE A { $node } RECUSADO POR LACO

remote-command-unsupported =
    .text = O NÓ { $node } NÃO ACEITA COMANDOS REMOTOS
    .tts = { $node } não aceita comandos remotos
    .morse = NO { $node } SEM COMANDOS REMOTOS

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] nó { $node } { $callsign }
       *[node] nó { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] nó { $node } { $callsign }
       *[node] nó { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NO { $node } { $callsign }
       *[node] NO { $node }
    }

priority-group-selected =
    .text = { $group }: NÓ { $peer } CONECTADO
    .tts = { $group }. { $peer } ligou-se
    .morse = { $group } NO { $peer } CONECTADO

priority-group-unavailable =
    .text = { $group } INDISPONÍVEL
    .tts = { $group } está indisponível
    .morse = { $group } INDISP

scheduled-link-change =
    .text = { $direction ->
        [connect] Ligação a { $target } em { $time_remaining }
       *[disconnect] Fim da ligação a { $target } em { $time_remaining }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] CONEXAO A { $target } EM { $time_remaining }
       *[disconnect] DESCONEXAO DE { $target } EM { $time_remaining }
        }

repeater-timed-out =
    .text = O repetidor atingiu o limite de emissão após { $duration }.
    .tts = O repetidor atingiu o limite de emissão após { $duration }.
    .morse = LIMITE TX APOS { $duration }

repeater-timeout-cleared =
    .text = O limite de emissão do repetidor foi reposto.
    .tts = O limite de emissão do repetidor foi reposto.
    .morse = LIMITE TX REARMADO

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } mês
           *[other] { $count } meses
            }
        [week] { $count ->
            [one] { $count } semana
           *[other] { $count } semanas
            }
        [day] { $count ->
            [one] { $count } dia
           *[other] { $count } dias
            }
        [hour] { $count ->
            [one] { $count } hora
           *[other] { $count } horas
            }
        [minute] { $count ->
            [one] { $count } minuto
           *[other] { $count } minutos
            }
       *[second] { $count ->
            [one] { $count } segundo
           *[other] { $count } segundos
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] MES
        [week] SEM
        [day] D
        [hour] H
        [minute] MIN
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head } e { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Nível de pico: { $peak_dbfs } dBFS. Nível eficaz: { $rms_dbfs } dBFS.
    .tts = Nível de pico: { $peak_dbfs } dBFS. Nível eficaz: { $rms_dbfs } dBFS.
    .morse = PICO { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = nenhum dígito
    .tts = nenhum dígito
    .morse = SEM DIGITOS
pad-test-overflow =
    .text = dígitos demais
    .tts = dígitos demais
    .morse = DIGITOS DEMAIS
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] asterisco
        [pound] cardinal
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] ASTERISCO
        [pound] CARDINAL
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Comando do rádio remoto concluído.
    .morse = REMOTO OK
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] O rádio remoto está ocupado. Tente novamente.
        [stopped] O rádio remoto está indisponível.
        [stale_source] Comando do rádio remoto cancelado.
       *[rejected] Falha no comando do rádio remoto. Erro { $code }.
        }
    .morse = REMOTE { $reason ->
        [busy] OCUPADO
        [stopped] INDISP
        [stale_source] CANCELADO
       *[rejected] ERR { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] hertz
        [2] miliwatts
        [3] D C S
        [4] decibéis
        [5] palavras por minuto
        [6] relação
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] PPM
        [6] RELACAO
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Frequência de receção
        [2] Frequência de transmissão
        [3] Modo
        [4] Largura da banda passante
        [5] V F O de receção
        [6] V F O de transmissão
        [7] Frequências separadas
        [8] Desvio de frequência do repetidor
        [9] Sintonia incremental de receção
        [10] Sintonia incremental de transmissão
        [11] Potência de transmissão
        [12] C T C S S de transmissão
        [13] C T C S S de receção
        [14] D C S de transmissão
        [15] D C S de receção
        [16] Codificação C T C S S
        [17] Descodificação C T C S S
        [20] Botão de emissão
        [21] Detecção de portadora
        [100] Ganho de áudio
        [101] Ganho de radiofrequência
        [102] Ganho do microfone
        [103] Silenciador
        [104] Compressão
        [105] Controle automático de ganho
        [106] Deslocamento da frequência intermediária
        [107] Pré-amplificador
        [108] Atenuador
        [109] Redução de ruído
        [110] Filtro de rejeição estreita
        [111] Velocidade do manipulador
        [200] Antena
        [300] Supressor de ruído impulsivo
        [301] Redução de ruído ativada
        [302] Filtro de rejeição automático
        [303] Filtro de rejeição manual
        [304] Compressor ativado
        [305] Acoplador de antena ativado
        [306] Escuta
        [307] Sintonia incremental de receção ativado
        [308] Sintonia incremental de transmissão ativada
        [400] Fonte de codificação
        [401] Fonte do sinal de descodificação
        [402] Fonte de programação da descodificação
        [403] D C S de transmissão invertido
        [404] D C S de receção invertido
       *[other] Definição { $selector }
        }
    .morse = AJ { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts }: { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Definições solicitados.
        [applied] Definições aplicados.
        [observed] Definições observados.
       *[memory] Definições da memória.
        } { $available ->
        [0] Indisponível.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] SOL
        [applied] APL
        [observed] OBS
       *[memory] MEM
        } { $available ->
        [0] N D
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Recepção em hertz
        [tx_hz] Transmissão em hertz
        [mode] Modo
        [bandwidth_hz] Banda passante em hertz
        [rx_vfo] V F O de receção
        [tx_vfo] V F O de transmissão
        [split] Frequências separadas ativadas
        [offset_hz] Deslocamento em hertz
        [rit_hz] Sintonia incremental de receção em hertz
        [rit_enabled] Sintonia incremental de receção ativado
        [xit_hz] Sintonia incremental de transmissão em hertz
        [xit_enabled] Sintonia incremental de transmissão ativada
        [power_mw] Potência em miliwatts
        [channel] Canal
        [encode_source] Fonte do codificador
        [encode_control_source] Fonte de controlo do codificador
        [encode_enabled] Codificador ativado
        [encode_ctcss_tenths_hz] C T C S S de codificação em hertz
        [encode_dcs_bits] Código D C S de codificação
        [encode_inverted] Codificação invertida
        [decode_source] Fonte do descodificador
        [decode_control_source] Fonte de controlo do descodificador
        [decode_enabled] Descodificador ativado
        [decode_ctcss_tenths_hz] C T C S S de descodificação em hertz
        [decode_dcs_bits] Código D C S de descodificação
        [decode_inverted] Descodificação invertida
        [tx_inhibited] Transmissão bloqueada
        [receive_permitted] Recepção permitida
        [serviced_ptt] PTT aplicado
        [running] Varrimento em curso
        [paused] Varrimento em pausa
        [list] Lista de varrimento
        [activity_hold] Retenção por atividade
        [direction] Sentido da varrimento
        [priority] Memória prioritária
        [failed_memory] Memória com falha
        [last_error] Último erro de varrimento
        [deadline_ms] Próxima ação em milissegundos
        [skipped] Itens ignorados
        [dwell_ms] Tempo de permanência em milissegundos
        [resume_delay_ms] Atraso de retomada em milissegundos
       *[memory] Memória atual
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODO
        [bandwidth_hz] BANDA HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SEP
        [offset_hz] DESL HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] POT MW
        [channel] CAN
        [encode_source] COD FONTE
        [encode_control_source] COD CTRL
        [encode_enabled] COD
        [encode_ctcss_tenths_hz] COD HZ
        [encode_dcs_bits] COD DCS
        [encode_inverted] COD INV
        [decode_source] DEC FONTE
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX BLOQ
        [receive_permitted] RX OK
        [serviced_ptt] PTT ATIVO
        [running] VARR
        [paused] PAUSA
        [list] LISTA
        [activity_hold] RET
        [direction] SENT
        [priority] PRI
        [failed_memory] FALHA MEM
        [last_error] ERR VARR
        [deadline_ms] PROX MS
        [skipped] IGN
        [dwell_ms] PERM MS
        [resume_delay_ms] RETOM MS
       *[memory] MEM
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Banda lateral superior
            [4] Banda lateral inferior
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] D S P do controlador
            [2] Externa
            [3] Rádio
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] D S P do controlador
            [2] Externa
            [3] Rádio
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] indisponível
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N D
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Memória
       *[scans] Lista de varrimento
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MEM
       *[scans] VARR
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, { $selector }. Leitura { $read }, escrita { $write }. De { $minimum } a { $maximum } { remote-unit.tts }, { $places } casas decimais.
    .morse = AJ { $selector } L { $read } G { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DEC { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Seletor { $selector }, opção { $value }.
    .morse = AJ { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = Não há mais { $catalog ->
        [capabilities] definições
        [memories] memórias
       *[scans] listas de varrimento
        }.
    .morse = FIM { $catalog ->
        [capabilities] AJ
        [memories] MEM
       *[scans] VARR
        }

dtmf-macro-stopped =
    .text = Macro de comandos interrompida
    .tts = Macro de comandos interrompida
    .morse = MACRO INTERROMPIDA

phone-authentication =
    .text = { $state ->
        [login] Marque o número da caixa de correio de voz e, a seguir, prima cardinal
        [password] Marque a palavra-passe e, a seguir, prima cardinal
        [authenticated] Acesso à caixa de correio de voz confirmado
        [unavailable] A operação solicitada está indisponível
        [failed] Falha no comando
       *[retry] Falha no acesso. Marque o número da caixa de correio de voz e, a seguir, prima cardinal
        }
    .tts = { $state ->
        [login] Marque o número da sua caixa de correio de voz e, a seguir, prima cardinal
        [password] Marque o seu código de acesso e, a seguir, prima cardinal
        [authenticated] Acesso à caixa de correio de voz confirmado
        [unavailable] A operação solicitada está indisponível
        [failed] Falha no comando
       *[retry] Falha no acesso. Marque o número da caixa de correio de voz e, a seguir, prima cardinal
        }
    .morse = { $state ->
        [login] CAIXA CARDINAL
        [password] CODIGO CARDINAL
        [authenticated] ACESSO OK
        [unavailable] OPERACAO INDISP
        [failed] FALHA COMANDO
       *[retry] FALHA ACESSO CAIXA CARDINAL
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] A operação solicitada está indisponível
        [muted] Áudio silenciado
        [unmuted] Áudio reposto
        [failed] Falha no comando
       *[completed] Comando concluído
        }
    .morse = { $result ->
        [unavailable] OPERACAO INDISP
        [muted] SILENCIADO
        [unmuted] AUDIO ATIVO
        [failed] FALHA COMANDO
       *[completed] COMANDO CONCLUIDO
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] A linha está ocupada.
        [unanswered] A chamada não foi atendida.
        [declined] A chamada foi recusada.
       *[failed] Não foi possível completar a chamada.
        }
    .morse = FALHA CHAMADA

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Marque o número da caixa e prima { $terminator }.
        [pin] Marque o seu código de acesso e depois { $terminator }. { voice-menu-back.tts }
        [retry] Falha no acesso. Marque o número da caixa e prima { $terminator }.
        [menu] { $voice ->
                [shown] 1 ouvir mensagens. 2 deixar mensagem.
               *[hidden] { "" }
            } { $phone ->
                [shown] 3 telefone para rádio.
               *[hidden] { "" }
            } { $announcement ->
                [shown] 4 anúncios.
               *[hidden] { "" }
            } Para terminar, prima { $terminator }.
        [folders] Prima 1 para recebidas ou 2 para guardadas. { voice-menu-back.tts }
        [inbox] 1 ouvir, 2 passar, 3 guardar, 4 apagar. { voice-menu-back.tts }
        [empty] Não há mais mensagens. { voice-menu-back.tts }
        [destination] Marque o número da caixa de destino e prima { $terminator }. { voice-menu-back.tts }
        [record-rf] Mantenha premido o P T T para gravar. Solte-o para terminar. { voice-menu-back.tts }
        [record-phone] Grave após o sinal. Para terminar, prima { $terminator }. { voice-menu-back.tts }
        [review] Gravação pronta. 1 ouvir, 2 regravar, 3 { $review_action ->
                [send] enviar
               *[save] guardar
            }. { voice-menu-back.tts }
        [saved] Guardado.
        [full] A caixa de mensagens está cheia.
        [interval] Marque o intervalo em minutos e depois { $terminator }. { voice-menu-back.tts }
        [announcement] Novo anúncio: prima 0. Anúncios existentes: prima 1. { voice-menu-back.tts }
       *[unavailable] A operação solicitada está indisponível.
        }
    .morse = { $state ->
        [mailbox] CAIXA { $terminator }
        [pin] CODIGO { $terminator } { voice-menu-back.morse }
        [retry] FALHA ACESSO CAIXA { $terminator }
        [menu] { $voice ->
                [shown] 1 OUVIR 2 DEIXAR MENSAGEM
               *[hidden] { "" }
            } { $phone ->
                [shown] 3 TELEFONE PARA RADIO
               *[hidden] { "" }
            } { $announcement ->
                [shown] 4 ANUNCIOS
               *[hidden] { "" }
            } TERMINE { $terminator }
        [folders] 1 RECEBIDAS 2 GUARDADAS { voice-menu-back.morse }
        [inbox] 1 OUVIR 2 PASSAR 3 GUARDAR 4 APAGAR { voice-menu-back.morse }
        [empty] SEM MAIS MENSAGENS { voice-menu-back.morse }
        [destination] CAIXA DESTINO { $terminator } { voice-menu-back.morse }
        [record-rf] MANTER PTT PARA GRAVAR SOLTAR PARA TERMINAR { voice-menu-back.morse }
        [record-phone] GRAVE APOS SINAL TERMINE { $terminator } { voice-menu-back.morse }
        [review] 1 OUVIR 2 REGRAVAR 3 { $review_action ->
                [send] ENVIAR
               *[save] GUARDAR
            } { voice-menu-back.morse }
        [saved] GUARDADO
        [full] CAIXA CHEIA
        [interval] MINUTOS { $terminator } { voice-menu-back.morse }
        [announcement] 0 NOVO 1 ANTERIORES { voice-menu-back.morse }
       *[unavailable] OPERACAO INDISP
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Para voltar, marque { $back } zero, depois { $terminator }.
    .morse = VOLTAR { $back } ZERO { $terminator }

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } tem uma nova mensagem.
       *[other] { $callsign } tem { $count } novas mensagens.
        }
    .morse = { $count ->
        [one] { $callsign } TEM UMA NOVA MENSAGEM
       *[other] { $callsign } TEM { $count } NOVAS MENSAGENS
        }


voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. 1 próximo. 2 intervalo. 3 substituir a gravação. { voice-menu-back.tts }
    .morse = { $name } 1 SEGUINTE 2 INTERVALO 3 SUBSTITUIR GRAVACAO { voice-menu-back.morse }
