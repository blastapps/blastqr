// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get blast_title => 'BLAST';

  @override
  String get send => 'Enviar';

  @override
  String get receive => 'Receber';

  @override
  String get my_files => 'Recebidos';

  @override
  String get ok => 'OK';

  @override
  String get done => 'Concluído';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get discard => 'Descartar';

  @override
  String get copy => 'Copiar';

  @override
  String get dismiss => 'Ignorar';

  @override
  String get pick_file_msg => 'Escolha um arquivo para enviar';

  @override
  String get keep_scanning_msg => 'Continua escaneando!';

  @override
  String get result => 'Resultado';

  @override
  String get file_name => 'Nome de arquivo';

  @override
  String get open => 'Abrir';

  @override
  String get share => 'Compartilhar';

  @override
  String get show_in_file_manager => 'Abrir no gerenciador de Arquivos';

  @override
  String get rename => 'Renomear';

  @override
  String get delete => 'Apagar';

  @override
  String get delete_msg => 'Realmente quer apagar este arquivo?';

  @override
  String get yes_delete => 'Sim, quero';

  @override
  String get save_to_downloads => 'Salvar no Downloads';

  @override
  String get save_to_files => 'Salvar nos Arquivos';

  @override
  String files_saved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos salvos',
      one: '1 arquivo salvo',
    );
    return '$_temp0';
  }

  @override
  String get file_options => 'Opções de arquivos';

  @override
  String get no_files_msg => 'Nenhum arquivo.';

  @override
  String saved_to(String path) {
    return 'Salvo em $path';
  }

  @override
  String received_in(String seconds, String speed) {
    return 'Recebido em ${seconds}s (${speed}kB/s)';
  }

  @override
  String get large_file => 'Transferência pode demorar';

  @override
  String large_file_msg(String duration) {
    return 'Transferência de arquivo grande, pode levar até $duration para ser concluída.';
  }

  @override
  String large_file_duration(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get image_compression => 'Compressão da imagem';

  @override
  String get image_quality => 'Qualidade';

  @override
  String get send_large_file => 'Vai enviando';

  @override
  String get low_memory => 'Grande demais para este aparelho';

  @override
  String get low_memory_msg =>
      'Esse arquivo é grande demais para este aparelho. O app provavelmente fechará antes de que a transferência seja concluída. Tente compartilhar um arquivo menor.';

  @override
  String get receive_anyway => 'Receber mesmo assim';

  @override
  String get generating_codes => 'Gerando códigos...';

  @override
  String get send_help_message =>
      'Escaneie este código QR com blastQR no aparelho onde você deseja receber este arquivo';

  @override
  String get scan_help_message =>
      'Para receber um arquivo, escaneie as sequências de códigos QR geradas';

  @override
  String get help => 'Ajuda';

  @override
  String get help_title => 'Como usar blastQR';

  @override
  String get help_title_1 => 'Baixe o blastQR no outro aparelho';

  @override
  String get help_message_1_1 =>
      'Baixe o blastQR em qualquer aparelho onde você quer receber ou enviar arquivos. Os dois aparelhos precisam ter blastQR instalado.';

  @override
  String get help_message_1_2 =>
      'Escaneie este código QR para baixar blastQR em outro aparelho. Este código aqui pode ser lido usando qualquer app de leitura de códigos QR. O blastQR está disponível para Android, iOS, Linux, macOS e Windows.';

  @override
  String get help_title_2 => 'Envio de arquivos';

  @override
  String get help_message_2 =>
      'Na tela principal do app, selecione um arquivo ou uma imagem que você quer enviar.\n\nO arquivo será gerado em uma sequência de códigos QR que você poderá escanear em outro aparelho que também tenha blastQR instalado.';

  @override
  String get help_title_3 => 'Recebendo arquivos';

  @override
  String get help_message_3 =>
      'No outro aparelho, escaneie a sequência de códigos QR usando blastQR, mude para seção “Receber”.\n\nOs arquivos recebidos são armazenados na seção “Recebidos” dentro do app.\n\nDICA: Se o processo de escaneamento parar, toque na tela para continuar com a transferência.';

  @override
  String get help_title_4 => 'Informação extra';

  @override
  String get help_message_4 =>
      '- As transferências de arquivos via blastQR são totalmente offline.\n\n- As informações transferidas NÃO são criptografadas e podem ser lidas por qualquer pessoa que tenha acesso à sequência de códigos gerados, mas você pode ativar a opção “Enviar criptografado por senha”. Evite usar blastQR para transferir informações confidenciais sem ativar a Criptografia primeiro e sempre use senhas fortes.\n\n- Devido à natureza da tecnologia, as transferências de arquivos pelo blastQR não são muito rápidas. Porém você pode alterar quantidade de códigos gerados na tela (botão de Tela cheia) e aumentar a “Velocidade de transmissão” nas Configurações, isto pode drasticamente elevar a velocidade.\n\n- Você também pode usar blastQR para escanear códigos QR comuns.\n\n- O blastQR é um projeto de código aberto. Você pode verificar o código-fonte em:';

  @override
  String get settings => 'Configurações';

  @override
  String get appearance => 'Aparência';

  @override
  String get language => 'Idioma';

  @override
  String get theme => 'Tema';

  @override
  String get theme_system => 'Sistema';

  @override
  String get theme_light => 'Claro';

  @override
  String get theme_dark => 'Escuro';

  @override
  String get pure_black => 'Use a cor preta';

  @override
  String get accent_color => 'Cor de destaque';

  @override
  String get animations => 'Fundo com animação';

  @override
  String get enabled => 'Ativado';

  @override
  String get disabled => 'Desativado';

  @override
  String get chunk_length => 'Bytes por código QR';

  @override
  String get playback_fps => 'Velocidade de transmissão';

  @override
  String get licenses => 'Licenças';

  @override
  String get source_code => 'Código-fonte';

  @override
  String get share_app => 'Compartilhe blastQR';

  @override
  String get file_format => 'Formato de arquivo';

  @override
  String get downscaling => 'Redimensionamento';

  @override
  String get camera_resolution => 'Resolução de visualização da câmera';

  @override
  String get feedback => 'Vibração e som';

  @override
  String get haptic_feedback => 'Resposta tátil';

  @override
  String get sound_feedback => 'Notificação sonora';

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String get filter_all => 'Todos';

  @override
  String get filter_images => 'Imagens';

  @override
  String get filter_videos => 'Vídeos';

  @override
  String get filter_audio => 'Áudio';

  @override
  String get filter_document => 'Documentos';

  @override
  String get filter_book => 'Livros';

  @override
  String get filter_other => 'Outros';

  @override
  String get older => 'Mais antigos';

  @override
  String get select_all => 'Selecione todos';

  @override
  String selected(int count) {
    return '$count selecionados';
  }

  @override
  String get delete_files_msg =>
      'Realmente quer apagar os arquivos selecionados?';

  @override
  String files_selected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos selecionados',
      one: '1 arquivo selecionado',
    );
    return '$_temp0';
  }

  @override
  String get file_missing => 'Arquivo não encontrado';

  @override
  String file_missing_msg(String name) {
    return '$name foi movido ou apagado.';
  }

  @override
  String get file_too_large => 'Arquivo muito grande';

  @override
  String get file_too_large_msg =>
      'Este arquivo excede o limite de 4 GB e não pode ser enviado.';

  @override
  String get low_speed_warning =>
      'Baixa velocidade da transferência. Para obter um melhor desempenho ajuste a posição e mantenha os aparelhos parados';

  @override
  String get send_file => 'Enviar arquivo';

  @override
  String get send_picture => 'Envie fotos e vídeos';

  @override
  String get send_file_subtitle => 'Qualquer tipo de arquivo';

  @override
  String get send_picture_subtitle => 'Da sua galeria de fotos';

  @override
  String get drop_files => 'Arraste os arquivos aqui';

  @override
  String get drop_files_subtitle => 'ou clique para escolher';

  @override
  String get desktop_receive_unsupported =>
      '* Recebimento de arquivos indisponível no Windows';

  @override
  String get recent => 'Recentes';

  @override
  String get clear_recent => 'Limpar';

  @override
  String get sending_settings => 'Envio';

  @override
  String get receiving_settings => 'Recebimento';

  @override
  String get restore_defaults => 'Restaurar';

  @override
  String get reset_to_default => 'Restaurar ao padrão';

  @override
  String get restore_defaults_msg =>
      'Realmente quer restaurar essas configurações aos valores padrão?';

  @override
  String get qr_codes_section => 'Códigos QR';

  @override
  String get chunk_length_hint =>
      '2935 bytes é o valor recomendado para obter o melhor desempenho na maioria dos aparelhos';

  @override
  String get min_code_size => 'Tamanho mínimo do código QR';

  @override
  String get min_code_size_hint =>
      'Os códigos adicionais são exibidos enquanto cada um mantiver, no mínimo, esse tamanho. Diminua esse valor para exibir mais códigos; aumente-o se o aparelho receptor não conseguir lê-los.';

  @override
  String get max_codes => 'Número máximo de códigos QR na tela';

  @override
  String get max_codes_hint =>
      'Quantidade máxima de códigos exibidos de uma vez. Reduza esse número se o aparelho receptor não conseguir ler todos eles.';

  @override
  String get playback_fps_hint =>
      '20 FPS é o valor recomendado para obter o melhor desempenho na maioria dos aparelhos';

  @override
  String get multi_qr_mode => 'Iniciar com tela cheia';

  @override
  String get multi_qr_mode_subtitle =>
      'Mostrar o máximo de códigos que coube na tela para aumentar a velocidade';

  @override
  String get compress_media_by_default => 'Redução da mídia por padrão';

  @override
  String get compress_media_by_default_subtitle =>
      'Arquivos menores com qualidade inferior são enviados mais rápido';

  @override
  String get hd_tooltip =>
      'Ativar o envio de fotos e vídeos em qualidade original';

  @override
  String get camera_section => 'Câmera';

  @override
  String get camera_resolution_hint =>
      'Resoluções mais altas detectam os códigos com mais confiabilidade, mas podem deixar a leitura mais lenta';

  @override
  String get resolution_max => 'Máxima';

  @override
  String get error => 'Erro';

  @override
  String get invalid_downscale_value =>
      'Valor inválido (deve ser maior que 100)';

  @override
  String downscaling_subtitle(String size) {
    return 'Reduzindo para ${size}px';
  }

  @override
  String get acoustic_detection => 'Detectar o sinal de conclusão';

  @override
  String get acoustic_detection_subtitle =>
      'Use o microfone para detectar quando uma transferência de arquivo for concluída';

  @override
  String get acoustic_feedback => 'Sinal de conclusão da transferência';

  @override
  String get transfer_complete => 'Transferência concluída!';

  @override
  String get keep_showing_qr => 'Mostrar o código QR de novo';

  @override
  String get mic_permission_title => 'Detecção automática de conclusão';

  @override
  String get mic_permission_message =>
      'blastQR pode detectar quando uma transferência é concluída captando um sinal sonoro de conclusão pelo microfone. Você gostaria de ativar este recurso?';

  @override
  String get mic_permission_allow => 'Permite acesso ao microfone';

  @override
  String get receive_failed_msg =>
      'Não foi possível salvar o arquivo. Ele pode estar corrompido ou ter um tamanho maior que 4 GB.';

  @override
  String get file_too_large_for_qr_size_msg =>
      'Este arquivo é grande demais para o limite atual de bytes por código QR. Aumente o número de bytes por código QR em Configurações > Envio.';

  @override
  String get receiving_generic => 'Recebendo arquivo...';

  @override
  String get update_required_title => 'Precisa atualizar';

  @override
  String get update_required_msg =>
      'Isso foi enviado de uma versão mais recente do blastQR. Atualize o app para poder receber.';

  @override
  String get sender_update_required_msg =>
      'Isso foi enviado de uma versão mais antiga do blastQR. Peça para atualizar o outro app.';

  @override
  String get send_encrypted => 'Enviar criptografado por senha';

  @override
  String get receiving_encrypted => 'Recebendo arquivo criptografado...';

  @override
  String get enter_password => 'Qual é a senha?';

  @override
  String get enter_password_msg =>
      'Este arquivo está criptografado. Digite a senha criada pelo remetente.';

  @override
  String get wrong_password => 'Senha incorreta. Tente outra vez.';

  @override
  String get unlock => 'Liberar';

  @override
  String get received_encrypted => 'Recebido criptografado';

  @override
  String get show_password => 'Mostrar a senha';

  @override
  String get password => 'Senha';

  @override
  String get new_password => 'Nova senha';

  @override
  String get edit_password => 'Editar a senha';

  @override
  String password_short_warning(int min) {
    return 'Use pelo menos $min caracteres.';
  }

  @override
  String get custom_password_title => 'Senha personalizada';

  @override
  String get custom_password_msg =>
      'O arquivo será criptografado com a seguinte senha.';

  @override
  String files_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String sending_files_count(int count) {
    return 'Enviando $count arquivos';
  }

  @override
  String get debug => 'Depuração';

  @override
  String get camera_zoom => 'Zoom da câmera';

  @override
  String get camera_zoom_hint =>
      'O zoom permite que a câmera leia códigos de uma distância maior, enquanto consegue focar. Isso ajuda em aparelhos que não podem focar de perto.';

  @override
  String get crop_camera_preview => 'Pré-visualização da câmera de recorte';

  @override
  String get crop_camera_preview_hint =>
      'Ocupa toda a tela, mas oculta as bordas.';

  @override
  String get progress_on_codes => 'Sobreposição durante progresso';

  @override
  String get progress_on_codes_hint =>
      'Exibe uma barra de progresso acima dos códigos QR escaneados.';

  @override
  String get advanced => 'Avançado';

  @override
  String get allow_video_hdr => 'Ativar HDR em vídeo';

  @override
  String get allow_video_hdr_hint =>
      'Desativado por padrão. O HDR pode combinar duas imagens num único quadro.';

  @override
  String get exposure_time => 'Tempo de exposição';

  @override
  String get exposure_time_hint =>
      'Exposição longa combina dois códigos num único quadro, quando o remetente muda de código no meio da captura. Uma exposição fixa aumenta o ISO para manter o brilho, de modo que a imagem fica com mais ruído.';

  @override
  String exposure_auto_capped(String ms) {
    return 'Automático, max $ms ms (default)';
  }

  @override
  String get exposure_auto => 'Automático, sem limite';

  @override
  String exposure_fixed(String ms) {
    return 'Fixado $ms ms';
  }

  @override
  String get camera_fps => 'FPS da câmera';

  @override
  String get camera_fps_hint =>
      'Taxas mais altas proporcionam mais chances de ler cada código. Estão listadas apenas as taxas que este aparelho aceita na resolução atual.';

  @override
  String get fps_default => 'Padrão';

  @override
  String fps_auto(String fps) {
    return 'Automático ($fps FPS)';
  }

  @override
  String get debug_share => 'Compartilhar';

  @override
  String get debug_clear => 'Limpar';

  @override
  String get debug_camera => 'Câmera';

  @override
  String get debug_device => 'Aparelho';

  @override
  String get debug_supported_frame_rates => 'FPS suportados';

  @override
  String get debug_save_frames => 'Salvar quadros de amostra';

  @override
  String get debug_save_frames_hint =>
      'Preserva alguns quadros da câmera por transferência, para ver ou compartilhar.';

  @override
  String get debug_last_transfers => 'Últimas transferências';

  @override
  String get debug_no_transfers => 'Sem transferências';

  @override
  String get debug_transfers_hint =>
      'As últimas 5 transferências, armazenadas na memória. O compartilhamento inclui todos os detalhes. Os códigos úteis são aqueles lidos pela primeira vez.';

  @override
  String get debug_unavailable => 'Indisponível';

  @override
  String get debug_status_receiving => 'Recebendo';

  @override
  String get debug_status_complete => 'Concluído';

  @override
  String get debug_status_stopped => 'Parado';

  @override
  String get debug_useful_codes => 'Códigos úteis';

  @override
  String get debug_codes_caught => 'Códigos detectados';

  @override
  String debug_codes_caught_value(int caught, int shown, String percent) {
    return '$caught de $shown mostrando ($percent)';
  }

  @override
  String debug_camera_value(String fps, String percent) {
    return '$fps FPS · $percent quadros com um código';
  }

  @override
  String get debug_decode => 'Decodificar';

  @override
  String debug_decode_value(String average, String p95) {
    return '$average avg · $p95 p95';
  }

  @override
  String get debug_exposure => 'Exposição';

  @override
  String debug_frame_codes(int read, int max) {
    return '$read de $max códigos lidos';
  }

  @override
  String get debug_frame_code_read => 'código lido';

  @override
  String get debug_frame_no_code => 'nenhum código lido';

  @override
  String debug_sample_frames_multi(int max) {
    return 'Quadros de amostragem (red: fewer than $max codes read)';
  }

  @override
  String get debug_sample_frames => 'Quadros de amostragem (red: no code read)';

  @override
  String get qr_code => 'Código QR';

  @override
  String get filter_qr => 'QR';

  @override
  String get filter_favorites => 'Favoritos';

  @override
  String get add_favorite => 'Adicionar aos favoritos';

  @override
  String get remove_favorite => 'Remover dos favoritos';

  @override
  String scanned_at(String date) {
    return 'Escaneado em $date';
  }

  @override
  String get copied => 'Copiado!';

  @override
  String get files_settings => 'Arquivos';

  @override
  String get show_in_files_app => 'Mostrar no aplicativo de Arquivos';

  @override
  String get show_in_files_app_hint =>
      'Permite abrir arquivos recebidos no aplicativo de Arquivos e no Finder em Mac conectado.';

  @override
  String get qr_tooltip_fps => 'Alterar a velocidade de transmissão';

  @override
  String get qr_tooltip_fullscreen => 'Tela cheia';

  @override
  String get qr_tooltip_tone_on => 'Parar de detectar o sinal de conclusão';

  @override
  String get qr_tooltip_tone_off =>
      'Detectar com microfone um sinal sonoro de conclusão';

  @override
  String get camera_permission_msg =>
      'blastQR não consegue acessar a câmera. Permita o acesso para receber arquivos.';

  @override
  String get enable_camera => 'Ativar a câmera';

  @override
  String compressing_videos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Compressing $count videos',
      one: 'Compressing video',
    );
    return '$_temp0';
  }

  @override
  String time_left_seconds(int seconds) {
    return 'Faltam aprox. $seconds s';
  }

  @override
  String time_left_minutes(int minutes) {
    return 'Faltam aprox. $minutes min';
  }

  @override
  String get preparing_transfer => 'Preparando transferência...';

  @override
  String get send_files_title => 'Enviar arquivos';

  @override
  String get photos_and_videos_section => 'Fotos e vídeos';

  @override
  String get video_quality => 'Qualidade de vídeo';

  @override
  String get video_quality_hint =>
      'Os vídeos são compactados para essa qualidade quando a opção HD está desativada';

  @override
  String get video_quality_original => 'Original';

  @override
  String get video_quality_low => 'Baixa (540p)';

  @override
  String get video_quality_lowest => 'Mais baixa (360p)';

  @override
  String get video_quality_potato => 'Baixíssima (240p)';

  @override
  String send_time_seconds(int seconds) {
    return 'Aprox. $seconds s para enviar';
  }

  @override
  String send_time_minutes(int minutes) {
    return 'Aprox. $minutes min para enviar';
  }

  @override
  String get stop_sending => 'Parar a transferência?';

  @override
  String get stop_sending_msg =>
      'O destinatário ainda não recebeu esse arquivo na íntegra.';

  @override
  String get stop => 'Parar';

  @override
  String get keep_sending => 'Continua enviando';

  @override
  String get screen_brightness_section => 'Brilho da tela';

  @override
  String get boost_brightness => 'Aumentar brilho';

  @override
  String get boost_brightness_subtitle =>
      'Deixa a tela mais brilhante enquanto mostra códigos QR';

  @override
  String get send_text => 'Enviar texto';

  @override
  String get paste => 'Colar';

  @override
  String get send_clipboard => 'Enviar área de transferência';

  @override
  String get clipboard_empty => 'A área de transferência está vazia';

  @override
  String get clipboard_empty_msg => 'Copie um texto ou uma imagem para enviar.';

  @override
  String get type_or_paste_text => 'Digite ou cole um texto';
}
