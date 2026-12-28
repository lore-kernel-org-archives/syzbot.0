Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467540;
	b=H1lEGQ+4NDfu+H6+Kvl0EDQAIZxPTQOlmewe0UaxPjsvuXckTJ1ny+o4s9sDu1F88KyG
	 7AimE7uA9szep66pX+6XsqyMAGRWUZSKpl9X2E5xFMIrt82TgzT+N0B3PVLpWwQZPYY0G
	 mSqqFebW0oIOvXoKnGoMptnxL3R1iDN6I7FdY6/fDqd9FoHmbyJDd/NhJRTAP85/yy5TU
	 bwvM4GuXxV1JihniLsHJuLUbF7PMK/thsCUC0PP4fEG/3nGTavoqiFccZrQ7uRiUI1Vof
	 tfM8S+sLtpS/B4QFZUYVusS1Q3S1v1Ojg+veD7yKwhC6IEU3Ezl7K2bZfqrgIuQ+4eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5LKrSWrwHJuuVJhc7xcL0VYrLGpL+JzOfbVb4gZIWyg=;
	b=CXEYZMUA28aDxtN5uOn6HGm2TWijVVUuvVoDh5pYlYdoPOqysyDPTVO5GQ5GyDzb1Jrz
	 C64jjiGk7UGVdBbQao6LtFrm4j8x/DXQiM4Ch4icm31s7dxkk7HndKifCj/EIFVkBGqQn
	 +FDtbtthkyNPEku6YPDxSs30tg7Klj4KodwHq07ritPkieT45EGRx9ePl95aNPCFL2LIC
	 ku6rrjRJ88x5nV50EFxuc9TtWVs0XZRuT/BthBsmfP483Cs8xS/uWnlTzE4gllye0FQFf
	 ZR4SqrQun9C+Wx7njcNr3ZTrLXazCxoWDfMxRSlNnvNvAxdwTXW1qR0saymEvgzlXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q4/qDhrc";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC824606A31F
	for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 14:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC824606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q4/qDhrc
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c56ac34384bso776209466b.0
        for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 06:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798467538; x=1799072338; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LKrSWrwHJuuVJhc7xcL0VYrLGpL+JzOfbVb4gZIWyg=;
        b=q4/qDhrc4Ydh0RwPgfWpJh0oQLdpbqWGgaYY7KcsFE9Wpe8n+Mv9jKQ1OcxwoFATT3
         IPLz4CQy2fVWIZaVVoLB7tq50E3wZMdAbwqF8Yr83rqhKeI36nUmfiQRtUA/SyVGasaU
         RDWMB2iWkHyclY5E3xsd0H2xsyJQZdBRnvp+eZNI/XIJJo0pKeVEoweEuDn5o4ElHe7z
         x1fW5fLkUgG9g/4Bv9wXAmUaajleuDIIille14sdd+By1tnzgK8OVc4QshgzH41+/Q1t
         AHPaKENPx11QyRHX31w3ButadkCszdj+PQcwquwGjEvFs5z0BLdw9ITQL1JM30shz8V+
         5iQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467538; x=1799072338;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LKrSWrwHJuuVJhc7xcL0VYrLGpL+JzOfbVb4gZIWyg=;
        b=nOucWI1XfK4jYWcjM0xcafwZgbUSr6I/be31+23B6lc9reAOzurF5gA3Johztglv3R
         KdvmIteGNt2+ovsOlUVFDPgPw6A2zhKclBw8sDP5OHYskAENIBPoU5HcpCi6OsWDhdeA
         60iMejMrY3sCmnta9MqZPUNDes/1a0CUGsZEK4UAWYYXvcCDcBJhnHajOF7zIe0lRenf
         LbwAAYn1LRDCwu2vSH5qwyMHatTrnCo2i2TsUSsIUBUG5yS2wrW2cPPu6x/lb+fE9uf8
         bonfbQuqY1qZhLKvLn5TCyYBQg8NMuwq7By2DxZ54ZfGFCjwepQFH37t5aa9kryZO8OB
         edqQ==
X-Gm-Message-State: AB4q+uHGZpT4yfk9vWFsqGrQenP2pa5HiGJn6L/TWRetZOU84tdE4uz/
	1uobVQlcxcAnPbZ8wD+9M1XsQ6sBiyUvILsfsMKfjRxnhwCKcLdo6E7EiBDwZkiTSIc=
X-Gm-Gg: AZFdTZent4QXW873lw6V14Y6htab3/5Br/2356ibaVh+Tq9LEOZFbzJfo/EzRz0hTJv
	XZLrWi08z0wAwA342o6SLPxoSuB4ePF6q1rp1rrZONMqE/1IsOYNvPuw3DyYxfCnGQKOb0cPPUM
	AgPwg7vpiuCMVwhd+7H965+C65wsyLKkKt89uGd213UX4bO88PmzGJKCXpZQSZU/opY862kixLk
	+ajsK8xek+QMyCkwnHa1lRsuQw4DfjU1akhOJhN2jIehODOK4/R1oiWcxCBv76lyM0sSECDvmEM
	4IpsemoxKsjiqtx9u/TRr6f7IkuZ1CRPfQvZcMJgzrvemicReKG/afZKbbjiTkq3plDaMg+pmNE
	wBiwjpBd8/L8XGy0rnZggTqGtwhDx5GcdfVPxHkal8Mi6FyqjxRBvmwKgrKi9ny80Rw0tBZR4TC
	oBkhHUxUNSJOeoJpNmCmwEarI6VI4bSCXoa3T8oTxZZhYV6/EagA2pIdbKE+QW/K47AmNQl3WE3
	l089MwtL2NI3MfGpPeTrXjYsZ2zwJ48np3yKxXeYQ2huztzqrShesfXlr83e8CItKdc3IKb+ZbZ
	OpowwvgwhsCaAkzkyHUqhEZy2A1grKcgz7LaXrE3E3AjrjSMnRZV6ALHI+y3lUPXa6p1BH8ks3u
	EVfKgrY27sT5ERmY3owDdI/1CRzUhMD3DFjG/OsftpgNi2E6N8lbkjpL47sK6bsekqcpAF9ejtj
	VC/ESm4Cw44mDJDZVlUgr35CFmpBhRSB3SETH/WcdyLcz+ycsFJopmvaj7aDclcjm78Vyw+apVB
	JOnwB0/ov0g
X-Received: by 2002:a17:907:94d5:b0:c33:923b:ad51 with SMTP id a640c23a62f3a-c59ea934c87mr1097969666b.45.1798467537835;
        Mon, 28 Dec 2026 06:18:57 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b54sm766623266b.23.2026.12.28.06.18.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:18:57 -0800 (PST)
Message-ID: <f2af3c15-36cd-41cc-ba77-20fe2ce5abb4@gmail.com>
Date: Mon, 28 Dec 2026 15:18:55 +0100
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] f2fs: initialize io_sleep_time in
 get_lock_elapsed_time()
To: syzbot <syzbot@kernel.org>, syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
References: <35e9d2ab-ed29-4b49-80e6-09ad44fb25c8@mail.kernel.org>
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Content-Language: en-US
In-Reply-To: <35e9d2ab-ed29-4b49-80e6-09ad44fb25c8@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 06:47, syzbot wrote:
> When CONFIG_TASK_DELAY_ACCT is enabled, get_lock_elapsed_time() only
> assigns ts->io_sleep_time if current->delays is non-NULL. However, per-task
> delay accounting is disabled by default at runtime (delayacct_on is 0), and
> allocation in __delayacct_tsk_init() can also fail, leaving current->delays
> NULL. Because callers pass uninitialized stack-allocated struct
> f2fs_lock_context instances (such as lc in __f2fs_build_free_nids()) to
> trace_lock_elapsed_time_start() and trace_lock_elapsed_time_end() declares
> tts uninitialized on the stack, both lc->ts.io_sleep_time and
> tts.io_sleep_time remain uninitialized. When the f2fs_lock_elapsed_time
> tracepoint is enabled and lock hold time exceeds max_lock_elapsed_time,
> trace_lock_elapsed_time_end() reads those uninitialized fields to compute
> io_sleep_time and other_time and passes them to
> trace_f2fs_lock_elapsed_time(), triggering a KMSAN uninit-value report and
> recording uninitialized stack-derived values in the trace event.
> 
> Initialize ts->io_sleep_time to 0 in get_lock_elapsed_time() when
> current->delays is NULL. Since get_lock_elapsed_time() is the only function
> that populates struct f2fs_time_stat, this ensures io_sleep_time is always
> initialized for both lc->ts and tts without changing callers across f2fs.
> When current->delays is NULL, io_sleep_time is reported as 0 and any
> unmeasured time is accounted in other_time.
> 
> Fixes: 79b3cebc70fc ("f2fs: add lock elapsed time trace facility for f2fs
> rwsemphore")
> 
> Fixes: 79b3cebc70fc ("f2fs: add lock elapsed time trace facility for f2fs rwsemphore")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
> Reported-by: syzbot+026667137bdee0b9e030@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=026667137bdee0b9e030
> Link: https://syzkaller.appspot.com/ai_job?id=a2ed6505-a23e-4481-8d57-70bceb44fe73
> To: "Chao Yu" <chao@kernel.org>
> To: "Jaegeuk Kim" <jaegeuk@kernel.org>
> To: <linux-f2fs-devel@lists.sourceforge.net>
> 
> ---
> diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
> index 5c5b45d3c..83909116b 100644
> --- a/fs/f2fs/checkpoint.c
> +++ b/fs/f2fs/checkpoint.c
> @@ -34,8 +34,7 @@ static inline void get_lock_elapsed_time(struct f2fs_time_stat *ts)
>  	ts->runnable_time = current->sched_info.run_delay;
>  #endif
>  #ifdef CONFIG_TASK_DELAY_ACCT
> -	if (current->delays)
> -		ts->io_sleep_time = current->delays->blkio_delay;
> +	ts->io_sleep_time = current->delays ? current->delays->blkio_delay : 0;
>  #endif
>  }
>  
> 
> 
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
Please drop the Fixes tag from the end of the description and make the
first paragraph shorter. Keep the code diff exactly as it is.

The description ends with its own copy of the Fixes tag, wrapped after
"f2fs", and the same tag is added again below the description. The mail
then carries the tag twice, once broken over two lines, and checkpatch
reports the broken copy. The tag added below the description is
correct, so only the copy inside the description has to go.

The first paragraph is one block of 14 lines. Its second sentence is
hard to follow, because it joins what the callers pass with what
trace_lock_elapsed_time_end() declares. The callers also pass the lock
context to the f2fs_down_*_trace() helpers, not directly to
trace_lock_elapsed_time_start(). A message along these lines would be
enough:

    f2fs: initialize io_sleep_time in get_lock_elapsed_time()

    get_lock_elapsed_time() stores the blkio delay of the current task
    only when current->delays is set and leaves ts->io_sleep_time
    untouched otherwise. current->delays is NULL when delay accounting
    was off at fork time, which is the default, or when its allocation
    failed. The start sample in the lock context of the caller and the
    end sample in trace_lock_elapsed_time_end() then both keep stale
    stack data in that field. When the f2fs_lock_elapsed_time event is
    enabled and a lock is held longer than max_lock_elapsed_time, the
    difference ends up in the io_sleep and other fields of the event,
    and KMSAN reports an uninit-value.

    Store 0 when current->delays is NULL. get_lock_elapsed_time() is
    the only writer of struct f2fs_time_stat, so this covers both
    samples, and the event then reports no IO sleep time and the
    remaining time as other, as on a kernel without
    CONFIG_TASK_DELAY_ACCT.

Thanks,
Krystian
