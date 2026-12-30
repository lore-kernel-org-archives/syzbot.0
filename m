Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642552;
	b=fH2rIs8Muqr/N60+xW2ul0Jlp612/rixG5SQ89Bzw8mQcbvGDM3IEkfvGF2aoHcvIc9k
	 MS6o4cJcYNRt/5c9YTwt8GTWJPKlXzssM5j989+eu3Kd0OWriwPdZtVI5i4y7fi+rCuyq
	 0x6v91YCQ3eEiA7z0Wz9mMzccmACtmEFq/mvQP/6gDksfBQIfuE8n9oQbSBVq1vnvSQJT
	 /ZSHOLuoEz6rZK27Bh25jTcS1A2KVw6FwGluS8m1dFog2/jTwUSy6J84bZEKxlwreAd97
	 JzTcmtIc/11OKvgfcJo1GaScdoCpeprNNl/B+ZouIR6hYXJqeKJf+g9Xf24uU7eUhgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LgZIruQbTU9lnHKVcMuRPTE7pKsIjWOPg9T5PHJ0P6k=;
	b=3Mfi46cWzHehu6qPIKZNgj0UH7Co+7bOlR6hZsy+oHo9g4Kl63wdkJt/TgP9jO3XOF/e
	 +91xyReXplAWBOyE77KouB05/byrmKnvkvQrhKZ6WjkmO0RMOkt5b9O5lmxdBDQ+v4DlF
	 6OXbaw8ziLbWgyEh3C7nq5YjbQAnlqCMRQ/PK3VjgYkmuBSU3myPfLpvG561dWNb8mR1V
	 +1KXSjp7t7tkze5G96hDy+xa8UyQshml9Nrki2ffvn6CgXo0PF2KZ2jgFHqyXNZvozukO
	 MCAhkEp+2bwsrquRsmELEuj6NCiM3vLucBhG8WdobNzJpT8AbT9Mup1CCVXWQIPzhOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C9uBfJYG;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70720606A31F
	for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 14:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70720606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C9uBfJYG
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c525b413cceso1185728566b.1
        for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 06:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798642551; x=1799247351; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LgZIruQbTU9lnHKVcMuRPTE7pKsIjWOPg9T5PHJ0P6k=;
        b=C9uBfJYGEg6I5m2pyomQXLxB0QH6NCmUIlTxiwg9SVA+8W+/qaqh9WQI+5Jv4PUzyH
         3Yw8W0eT+2/BLg2zsWdpZQiANSJ+KNjMxcSRBuZ3AKhc0eO7PXURM2h+3KtCO47ISZ5i
         1i4uJN+WnE9RaAqbPBmFX8rCcBiE+iY23J0EDovT72IVbiBLvQ+GPXBmlWfMiziKmv1k
         7CR93Iokv4jgNT+Tp4gx+h9afyy6kV9+3a9Ukpa7ToWBVH+fguVU7Fp48xXutqhiJjzV
         MWRlv8/UbgJQYiJe2x5YW8obHDnOAieI/V7zF2fe4Roe9NOSxYbulIVArZQy7Im0zAuE
         zyrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798642551; x=1799247351;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgZIruQbTU9lnHKVcMuRPTE7pKsIjWOPg9T5PHJ0P6k=;
        b=JmVhVfTt3KGxr0gIbA9DyZPW68AAhPyuiH8PEA0GQJJpQRhvTIqCBSPPZ3WeeyW0kX
         Xbdr5HnytkU5DsaX8dxTMdCJXOB9tc6Jzhid3LSKSQkO0stxshw2gsIslnVkEHpf8v6m
         s+hUI1+bg/0YJp8bulu8jDUpqw/cERhkECOtXYwO4r65Pnk267D9gntP1dnI1lu7aSh/
         uChbS85y1pPO6Dm/pnIgs27SgqoOIKsTJPT7eqAmLmfmiDJ/VyHl7kksFLEq4idTqaJi
         8aWCGuOb3zuvfwc7nmh8yB1Ou0vix1yAqNAFMbrrDhuzZoFkeXr6GbG2n8I2JwnlUyGf
         ULWA==
X-Gm-Message-State: AB4q+uFSfhr4zvq0CFP8pMTnghGQtXtQH14azrLN7mNLSTeS7rBzj6ge
	ksZbI2SuZ+jRhWb4AUVN+i4bcI3QmALD0KZ75eixxq4yymCXu98ImQ2A
X-Gm-Gg: AZFdTZcMl7Q9bkmUX2tRfvXUK4pjWlDY4RdLF3ImPGyJNcN96Xs2YFlSb6v9MQx3Hof
	kYR65/fBFXDTTlwaoMq8qamZ6Wgupb9taSbTfzc6JorCAaiZkcRXdEhtfHGvkocOdSWYrgUjZvc
	ltqKs5Hda5GYnUxsFF5hWTnNNR0kn+KhlNT0qfcZUQ0EwLpGPh/Vg6qAprV2/FITK71rgrLwGeM
	d6AxQUprIrqmo0Uk+HFFEz9IDPY5NZLZA95OCqHWelt28Eaa8v7dLHEA9QWscNY16Xf+r2mqrJ+
	4X+MPDYwwQzQ7shV0NfPdf8lHacJCyRPk5/GptV6OloToiKWunTAqf2/uCNh1gFWe6DXIBLYMOF
	qTwFPTEIzY4SP18hK/5D2Ge2ONvIV1cs3TdKqWEEXyptc/3FB4NiF44qowARXdrYjDrfLW+usgV
	/i+wGhe+G+CC0yyb0rQaunyvnbhhDeiupkVU0RzumCvnFoTyxOU0m57MKwZvaJxN5Ob/+6h4xEn
	ehib3tcVzbWqafCWpBfgs4rX67T19HjTIAbBP/oV6+xf6zA+hQfpLE3zkbUbsBjPs3vOLCAOtcT
	ACQITJI8b+sZGZYXNr2ImbXMqD9JwqWVauWCeazFoNAvEVX3KJo1L1AZIZ2uPk9VtukPQ3G7Wsb
	oWVnocK5iH21LWuqc5xn0/OIUyD5fLH4G5SE8saa3uZ21qAt9CoOc8oef0Db2K9zB/abwPE32LL
	6nqkDIDHbIc4rTkaTR+r7yxaNFrl+ySkc22FChPlDkpyyiUb7YoOeuwFQItpKp9EN3bTQOvhHoT
	/i4D7gwPpKq
X-Received: by 2002:a17:907:3e07:b0:c55:8f9e:ad18 with SMTP id a640c23a62f3a-c59ea80eb7emr1509113966b.30.1798642550500;
        Wed, 30 Dec 2026 06:55:50 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637508sm986396466b.57.2026.12.30.06.55.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 06:55:50 -0800 (PST)
Message-ID: <d338d2cb-21f6-471a-9ba7-294ac39d5602@gmail.com>
Date: Wed, 30 Dec 2026 15:55:48 +0100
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
Subject: Re: [PATCH RFC] tipc: validate header and payload sizes in
 tipc_disc_rcv()
To: syzbot <syzbot@kernel.org>, syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
References: <fde67a4e-e3ed-4531-ae4b-05cdcccc45f7@mail.kernel.org>
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Content-Language: en-US
In-Reply-To: <fde67a4e-e3ed-4531-ae4b-05cdcccc45f7@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

#syz reject

> +	if (msg_hdr_sz(hdr) < MAX_H_SIZE ||
> +	    ((msg_node_capabilities(hdr) & TIPC_NODE_ID128) &&
> +	     msg_data_sz(hdr) < NODE_ID_LEN) ||
> +	    skb_linearize(skb)) {

The conditional node identity length check addresses the reported read,
but the MAX_H_SIZE floor also drops valid 40-byte Ethernet and
InfiniBand discovery messages from nodes before v4.1. Commit
948fa2d115c5 changed the sender to MAX_H_SIZE. These older messages are
accepted before this patch. The maintainer rejected the same floor
because it breaks the compatibility rule of TIPC [1].

The maintainer also declined a proposed revision that preserved the
40-byte format while checking the advertised node identity length [2].
No further revision is requested here given that response.

This rejection applies to this patch version. It does not mark the
underlying bug as fixed or invalid.

[1] https://lore.kernel.org/all/AM7P189MB1137AEF136434E219D4075C3C6432@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM/
[2] https://lore.kernel.org/all/DU0P189MB236926720F0346018B5E183AC65C2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM/

Thanks,
Krystian
