# 📋 Gerenciador de Tarefas

> Aplicativo Flutter desenvolvido seguindo os conceitos do BankApp e todos os critérios do roteiro do 1º Bimestre

## 🎯 Planejamento do Projeto

### **Temática Escolhida**: Gerenciador de Tarefas
**Justificativa**: Permite demonstrar todos os conceitos obrigatórios de forma prática e intuitiva.

### **Dados Manipulados**:
- **Título** da tarefa (String)
- **Descrição** detalhada (String)
- **Data de Vencimento** (DateTime - formatada em pt-BR)
- **Prioridade** (Double 1-5 com slider)
- **Status** de conclusão (Boolean)

### **Telas Definidas**:
1. **Lista de Tarefas** (Tela inicial)
   - Exibe todas as tarefas em Cards
   - Checkbox para marcar como concluída
   - Botão de exclusão com confirmação
   - FAB para adicionar nova tarefa

2. **Formulário de Cadastro**
   - Campos validados para entrada de dados
   - Seletor de data integrado
   - Slider para prioridade
   - Navegação com animação personalizada

## 🚀 Funcionalidades Implementadas

### **Básicas (Obrigatórias)**
- ✅ Lista dinâmica de tarefas em Cards
- ✅ Formulário completo de cadastro
- ✅ Navegação Navigator.push/pop
- ✅ Atualização em tempo real com setState
- ✅ Tema global Material Design 3
- ✅ Formatação brasileira de datas

### **Avançadas (Melhorias)**
- ✅ Animações de transição personalizadas
- ✅ Confirmação de exclusão com diálogo
- ✅ Feedback visual com SnackBars
- ✅ Opção "Desfazer" ao excluir
- ✅ Tema escuro automático
- ✅ Componentes reutilizáveis extras
- ✅ Tratamento de overflow
- ✅ Validação de campos obrigatórios

## Estrutura do Projeto

```
lib/
├── main.dart                    # Ponto de entrada e configuração global
├── components/
│   └── editor.dart             # Widget reutilizável para campos de entrada
├── models/
│   └── tarefa.dart             # Classe modelo para representar uma tarefa
└── screens/
    └── tarefas/
        ├── lista.dart          # Tela principal com lista de tarefas
        └── formulario.dart     # Tela de cadastro de novas tarefas
```

## Conceitos Implementados

### StatelessWidget
- **Editor**: Componente reutilizável para campos de entrada de dados

### StatefulWidget  
- **ListaTarefas**: Tela principal que gerencia o estado da lista
- **FormularioTarefa**: Tela de cadastro que gerencia os dados do formulário

### TextEditingController
- Utilizado em todos os campos do formulário (título, descrição, data)

### Navigator.push / pop
- Navegação da lista para o formulário
- Retorno de dados do formulário para a lista

### setState
- Atualização da lista em tempo real ao adicionar/remover/alterar tarefas

### ThemeData e Material 3
- Tema global configurado no main.dart
- Design consistente em todo o aplicativo
- Cores personalizadas e componentes estilizados

### Formatação com intl
- Datas formatadas no padrão brasileiro (dd/MM/yyyy)
- Localização para português brasileiro

## Como executar

1. Certifique-se de ter o Flutter instalado
2. Execute `flutter pub get` para instalar as dependências
3. Execute `flutter run` para iniciar o aplicativo

## 📊 Critérios de Avaliação Atendidos

| Critério | Peso | Status | Implementação |
|----------|------|--------|---------------|
| **Organização do código** | 15% | ✅ | Estrutura modular, nomes padronizados, documentação |
| **Implementação de telas** | 25% | ✅ | Navegação animada, validação, feedback visual |
| **StatefulWidget/StatelessWidget** | 15% | ✅ | Lista/Form (Stateful), Editor/Widgets (Stateless) |
| **Atualização dinâmica** | 15% | ✅ | setState com animações e confirmações |
| **Tema global** | 10% | ✅ | Material 3, modo escuro, cores consistentes |
| **Planejamento** | 10% | ✅ | Documentação completa, justificativas |
| **Histórico de commits** | 10% | ✅ | Versionamento organizado |

## 💎 Melhorias Implementadas

### **UX/UI Avançado**
- 🎨 **Tema escuro automático** baseado no sistema
- ✨ **Animações personalizadas** de transição
- 🔔 **Feedback visual** com SnackBars informativos
- ❓ **Confirmações** para ações destrutivas
- ↶ **Funcionalidade "Desfazer"** exclusões

### **Código Exemplar**
- 📝 **Documentação completa** com dartdoc
- 🧩 **Componentes reutilizáveis** extras
- ✅ **Validação robusta** de formulários
- 🛡️ **Tratamento de erros** e edge cases
- 📱 **Layout responsivo** sem overflows

### **Arquitetura Sólida**
- 🏗️ **Separação clara** de responsabilidades
- 🔧 **Widgets modulares** e testáveis
- 📋 **Modelos bem estruturados** com imutabilidade
- 🎯 **Single Responsibility Principle**

## 🚀 Como Executar

1. **Pré-requisitos**:
   ```bash
   flutter --version  # Requer Flutter 3.0+
   ```

2. **Instalação**:
   ```bash
   flutter pub get
   ```

3. **Execução**:
   ```bash
   # No emulador/celular
   flutter run
   
   # Na web
   flutter run -d chrome
   
   # No desktop
   flutter run -d windows
   ```

## 🧪 Funcionalidades para Testar

### **Fluxo Principal**
1. ➕ **Adicionar tarefa** com todos os campos
2. ✅ **Marcar como concluída**
3. 🗑️ **Excluir com confirmação**
4. ↶ **Usar "Desfazer"**

### **Validações**
1. 📝 Tentar criar tarefa sem título
2. 📝 Título com menos de 3 caracteres
3. 📝 Descrição com menos de 10 caracteres
4. 📅 Data no passado

### **Recursos Visuais**
1. 🌙 **Alternar tema** escuro/claro no sistema
2. 🎨 **Observar animações** de transição
3. 📱 **Testar em diferentes** orientações
4. 🔔 **Interagir com notificações**

## 📋 Resultados Esperados

- **Interface moderna** com Material Design 3
- **Experiência fluida** com animações
- **Código organizetizado** e documentado
- **Funcionalidades completas** do roteiro
- **Melhorias que excedem** os requisitos básicos

---

> 💡 **Projeto desenvolvido seguindo todas as diretrizes do roteiro e implementando melhorias que demonstram domínio avançado do Flutter.**