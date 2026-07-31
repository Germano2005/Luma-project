import 'package:flutter/material.dart';
import 'dart:math';

class OnboardingScreens extends StatefulWidget {
  const OnboardingScreens({super.key});

  @override
  State<OnboardingScreens> createState() => _OnboardingScreensState();
}

class _OnboardingScreensState extends State<OnboardingScreens> {
  int currentStep = 0;

  // Dados selecionados pelo usuário
  String selectedWelcome = '';
  String selectedIntroduction = '';
  String selectedName = '';
  String selectedAge = '';
  String selectedReason = '';
  String selectedFeeling = '';
  String selectedTrack = '';

  // Cores da paleta
  final Color primaryColor = const Color(0xFF9e182b);
  final Color secondaryColor = const Color(0xFFf2afbc);
  final Color backgroundColor = const Color(0xFFfef1e4);
  final Color darkColor = const Color(0xFF19070b);

  // Listas de opções
  final List<String> welcomeMessages = [
    'Que alegria te receber aqui.',
    'Bem-vinda a este espaço feito para você.',
    'É muito bom ter você aqui.',
    'Que bom ter você com a gente.',
    'Que bom que você chegou.',
    'Que bom ter você aqui.',
  ];

  final List<String> introductionMessages = [
    'Antes de seguir, vamos dar um nome e um rosto a este cuidado.',
    'Queremos saber quem está aqui.',
    'Este cuidado começa conhecendo a mulher por trás da tela.',
    'Antes de seguir, vamos deixar este espaço com a sua cara.',
    'Vamos começar colocando você no centro deste cuidado. Queremos saber um pouquinho sobre você',
  ];

  final List<String> ageOptions = [
    'Até 17',
    '18 a 24',
    '25 a 34',
    '35 a 44',
    '45+',
  ];

  final List<String> reasonOptions = [
    'Quero entender melhor meu corpo',
    'Quero acompanhar meu ciclo',
    'Quero cuidar mais do meu bem-estar',
    'Tenho alguns sinais que quero observar',
    'Quero começar com calma',
  ];

  final List<String> feelingOptions = [
    'Bem',
    'Mais ou menos',
    'Cansada',
    'Sensível',
    'Oscilando bastante',
  ];

  final List<String> trackOptions = [
    'Corpo',
    'Ciclo',
    'Humor',
    'Sono e energia',
    'Saúde íntima',
    'Tudo isso junto',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              backgroundColor,
              secondaryColor.withOpacity(0.3),
              backgroundColor,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                // Indicador de progresso
                _buildProgressIndicator(),
                const SizedBox(height: 20),

                // Conteúdo principal
                Expanded(
                  child: _buildCurrentStep(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 40,
          height: 4,
          decoration: BoxDecoration(
            color: index <= currentStep
                ? primaryColor
                : secondaryColor.withOpacity(0.3),
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }),
    );
  }

  Widget _buildCurrentStep() {
    switch (currentStep) {
      case 0:
        return _buildWelcomeStep();
      case 1:
        return _buildIntroductionStep();
      case 2:
        return _buildBlock1Step();
      case 3:
        return _buildBlock2Step();
      default:
        return const SizedBox();
    }
  }

  // TELA 1: Boas-vindas
  Widget _buildWelcomeStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.favorite_outline,
          size: 48,
          color: primaryColor,
        ),
        const SizedBox(height: 16),
        Text(
          'Olá, seja bem-vinda!',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: darkColor,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Escolha a mensagem que mais combina com o que você gostaria de ouvir hoje:',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: darkColor.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 24),
        Expanded(
          child: ListView.builder(
            itemCount: welcomeMessages.length,
            itemBuilder: (context, index) {
              final message = welcomeMessages[index];
              final isSelected = selectedWelcome == message;
              return _buildOptionCard(
                text: message,
                isSelected: isSelected,
                onTap: () {
                  setState(() {
                    selectedWelcome = message;
                  });
                },
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        _buildNextButton(),
      ],
    );
  }

  // TELA 2: Frases de introdução
  Widget _buildIntroductionStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.people_outline,
          size: 48,
          color: primaryColor,
        ),
        const SizedBox(height: 16),
        Text(
          'Vamos nos conhecer melhor',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: darkColor,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Escolha a frase que mais ressoa com você:',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: darkColor.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 24),
        Expanded(
          child: ListView.builder(
            itemCount: introductionMessages.length,
            itemBuilder: (context, index) {
              final message = introductionMessages[index];
              final isSelected = selectedIntroduction == message;
              return _buildOptionCard(
                text: message,
                isSelected: isSelected,
                onTap: () {
                  setState(() {
                    selectedIntroduction = message;
                  });
                },
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        _buildNextButton(),
      ],
    );
  }

  // TELA 3: Bloco 1 - Identificação
  Widget _buildBlock1Step() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.person_outline,
            size: 48,
            color: primaryColor,
          ),
          const SizedBox(height: 16),
          Text(
            'Queremos conhecer você',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: darkColor,
            ),
          ),
          const SizedBox(height: 24),

          // Pergunta 1: Nome
          Text(
            'Como você gostaria de ser chamada?',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: darkColor,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            decoration: InputDecoration(
              hintText: 'Digite seu nome ou apelido...',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: primaryColor,
                  width: 2,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            style: TextStyle(color: darkColor),
            onChanged: (value) {
              setState(() {
                selectedName = value;
              });
            },
          ),
          const SizedBox(height: 24),

          // Pergunta 2: Idade
          Text(
            'Qual faixa etária combina com você hoje?',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: darkColor,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ageOptions.map((option) {
              final isSelected = selectedAge == option;
              return _buildChipOption(
                text: option,
                isSelected: isSelected,
                onTap: () {
                  setState(() {
                    selectedAge = option;
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24),

          // Pergunta 3: Motivo
          Text(
            'O que te trouxe até aqui?',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: darkColor,
            ),
          ),
          const SizedBox(height: 8),
          ...reasonOptions.map((option) {
            final isSelected = selectedReason == option;
            return _buildOptionCard(
              text: option,
              isSelected: isSelected,
              onTap: () {
                setState(() {
                  selectedReason = option;
                });
              },
            );
          }).toList(),
          const SizedBox(height: 16),
          _buildNextButton(),
        ],
      ),
    );
  }

  // TELA 4: Bloco 2 - Rotina e percepção
  Widget _buildBlock2Step() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.self_improvement_outlined,
            size: 48,
            color: primaryColor,
          ),
          const SizedBox(height: 16),
          Text(
            'Sua rotina e percepção',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: darkColor,
            ),
          ),
          const SizedBox(height: 24),

          // Pergunta 1: Sentimentos
          Text(
            'Nos últimos dias, como você tem se sentido?',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: darkColor,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: feelingOptions.map((option) {
              final isSelected = selectedFeeling == option;
              return _buildChipOption(
                text: option,
                isSelected: isSelected,
                onTap: () {
                  setState(() {
                    selectedFeeling = option;
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24),

          // Pergunta 2: O que acompanhar
          Text(
            'O que você gostaria de acompanhar primeiro?',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: darkColor,
            ),
          ),
          const SizedBox(height: 8),
          ...trackOptions.map((option) {
            final isSelected = selectedTrack == option;
            return _buildOptionCard(
              text: option,
              isSelected: isSelected,
              onTap: () {
                setState(() {
                  selectedTrack = option;
                });
              },
            );
          }).toList(),
          const SizedBox(height: 16),
          _buildFinishButton(),
        ],
      ),
    );
  }

  // Widgets auxiliares
  Widget _buildOptionCard({
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: isSelected ? 4 : 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected ? primaryColor : secondaryColor.withOpacity(0.3),
          width: isSelected ? 2 : 1,
        ),
      ),
      color: isSelected ? secondaryColor.withOpacity(0.2) : Colors.white,
      child: ListTile(
        title: Text(
          text,
          style: TextStyle(
            color: isSelected ? primaryColor : darkColor,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        selected: isSelected,
        onTap: onTap,
        trailing: isSelected
            ? Icon(Icons.check_circle, color: primaryColor)
            : null,
      ),
    );
  }

  Widget _buildChipOption({
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return FilterChip(
      label: Text(
        text,
        style: TextStyle(
          color: isSelected ? primaryColor : darkColor,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      onSelected: (_) => onTap(),
      selectedColor: secondaryColor.withOpacity(0.4),
      checkmarkColor: primaryColor,
      backgroundColor: Colors.white,
      side: BorderSide(
        color: isSelected ? primaryColor : secondaryColor.withOpacity(0.3),
        width: isSelected ? 2 : 1,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }

  Widget _buildNextButton() {
    bool isEnabled = false;

    switch (currentStep) {
      case 0:
        isEnabled = selectedWelcome.isNotEmpty;
        break;
      case 1:
        isEnabled = selectedIntroduction.isNotEmpty;
        break;
      case 2:
        isEnabled = selectedName.isNotEmpty && selectedAge.isNotEmpty && selectedReason.isNotEmpty;
        break;
    }

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isEnabled
            ? () {
          setState(() {
            currentStep++;
          });
        }
            : null,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: isEnabled ? primaryColor : secondaryColor.withOpacity(0.3),
          foregroundColor: isEnabled ? Colors.white : darkColor.withOpacity(0.3),
          elevation: isEnabled ? 4 : 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Continuar',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isEnabled ? Colors.white : darkColor.withOpacity(0.3),
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward,
              color: isEnabled ? Colors.white : darkColor.withOpacity(0.3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFinishButton() {
    bool isEnabled = selectedFeeling.isNotEmpty && selectedTrack.isNotEmpty;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isEnabled
            ? () {
          _showCompletionDialog();
        }
            : null,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: isEnabled ? primaryColor : secondaryColor.withOpacity(0.3),
          foregroundColor: isEnabled ? Colors.white : darkColor.withOpacity(0.3),
          elevation: isEnabled ? 4 : 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Concluir',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isEnabled ? Colors.white : darkColor.withOpacity(0.3),
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.check_circle_outline,
              color: isEnabled ? Colors.white : darkColor.withOpacity(0.3),
            ),
          ],
        ),
      ),
    );
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Icon(Icons.celebration, color: primaryColor),
              const SizedBox(width: 8),
              Text(
                'Cadastro Concluído!',
                style: TextStyle(
                  color: darkColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Que bom ter você aqui, $selectedName! 💜',
                style: TextStyle(
                  color: darkColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: secondaryColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSummaryItem('Faixa etária', selectedAge),
                    _buildSummaryItem('Motivo', selectedReason),
                    _buildSummaryItem('Como se sente', selectedFeeling),
                    _buildSummaryItem('Vai acompanhar', selectedTrack),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Divider(color: Color(0xFFf2afbc)),
              Text(
                'Seu cuidado começa agora. Estamos aqui para você. 💕',
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: darkColor.withOpacity(0.7),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context); // Volta para a Home
              },
              style: TextButton.styleFrom(
                foregroundColor: primaryColor,
              ),
              child: const Text('Ir para o app'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSummaryItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: darkColor,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: darkColor.withOpacity(0.8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}